import 'package:flutter/material.dart';
import '../models/produto.dart';
import 'cadastro_produto.dart';
import 'detalhe_produto.dart';

class ListaProdutosScreen extends StatefulWidget {
  const ListaProdutosScreen({super.key});

  @override
 State<ListaProdutosScreen> createState() => _ListaProdutosScreenState();
}

class _ListaProdutosScreenState extends State<ListaProdutosScreen> {
  List<Produto> produtos = [];

  Future<void> _irParaCadastro() async {
  final produto = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CadastroProdutoScreen(),
    ),
  );

  if (produto != null) {
    setState(() => produtos.add(produto));
  }
}

  void _irParaDetalhes(Produto produto) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheProdutoScreen(produto: produto),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Produtos'),
      ),

      body: produtos.isEmpty
          ? const Center(
              child: Text('Nenhum produto cadastrado'),
            )
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (context, index) {
                final produto = produtos[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Card(
                  elevation: 5,
                  color: Theme.of(context).colorScheme.primary,
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
              ),
    child: ListTile(
      title: Text(
        produto.nome,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        'R\$ ${produto.preco.toStringAsFixed(2)}',
        style: const TextStyle(color: Colors.white70),
      ),
      trailing: const Icon(Icons.arrow_forward, color: Colors.white),
      onTap: () => _irParaDetalhes(produto),
    ),
  ),
);
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: _irParaCadastro,
        child: const Icon(Icons.add),
      ),
    );
  }
}