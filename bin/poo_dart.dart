import 'dart:io';

// ╔══════════════════════════════════════════════════════════════╗
// ║                CLASE PRODUCTO                                ║
// ╚══════════════════════════════════════════════════════════════╝
class Producto {
  String codigo;
  String nombre;
  String categoria;
  double precio;
  int cantidad;

  Producto({
    required this.codigo,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.cantidad,
  });

  // Método para mostrar la información completa del producto
  void mostrarInfo() {
    print('┌─────────────────────────────────────────────');
    print('│ Código: $codigo');
    print('│ Nombre: $nombre');
    print('│ Categoría: $categoria');
    print('│ Precio: \$${precio.toStringAsFixed(2)}');
    print('│ Cantidad: $cantidad');
    print('│ Subtotal: \$${(precio * cantidad).toStringAsFixed(2)}');
    print('└─────────────────────────────────────────────');
  }

  double get subtotal => precio * cantidad;
}

// ╔══════════════════════════════════════════════════════════════╗
// ║                CLASE CARRITO DE COMPRAS                      ║
// ╚══════════════════════════════════════════════════════════════╝
class CarritoCompra {
  List<Producto> productos = [];

  // Método para agregar productos
  void agregarProducto(Producto producto) {
    // Si el producto ya existe, suma la cantidad
    int index = productos.indexWhere((p) => p.codigo == producto.codigo);
    if (index != -1) {
      productos[index].cantidad += producto.cantidad;
      print(' Se actualizó la cantidad de "${producto.nombre}".');
    } else {
      productos.add(producto);
      print(' "${producto.nombre}" agregado al carrito.');
    }
  }

  // Mostrar productos del carrito
  void mostrarCarrito() {
    if (productos.isEmpty) {
      print('\n El carrito está vacío.');
      return;
    }

    print('\n' + '=' * 60);
    print(' CONTENIDO DEL CARRITO');
    print('=' * 60);

    for (int i = 0; i < productos.length; i++) {
      var p = productos[i];
      print('${i + 1}. ${p.nombre} (${p.categoria})');
      print('   Código: ${p.codigo}');
      print('   Precio: \$${p.precio.toStringAsFixed(2)}');
      print('   Cantidad: ${p.cantidad}');
      print('   Subtotal: \$${p.subtotal.toStringAsFixed(2)}');
      print('   ────────────────────────────────');
    }
  }

  // Calcular total
  void imprimirTotal() {
    if (productos.isEmpty) {
      print('\n  No hay productos en el carrito.');
      return;
    }

    double total = 0;
    int totalItems = 0;

    for (var p in productos) {
      total += p.subtotal;
      totalItems += p.cantidad;
    }

    print('\n' + '=' * 50);
    print(' RESUMEN DE COMPRA');
    print('=' * 50);
    print('• Productos diferentes: ${productos.length}');
    print('• Cantidad total de items: $totalItems');
    print('• Total a pagar: \$${total.toStringAsFixed(2)}');
    print('=' * 50);
  }
}

// ╔══════════════════════════════════════════════════════════════╗
// ║                     FUNCIÓN PRINCIPAL                        ║
// ╚══════════════════════════════════════════════════════════════╝
void main() {
  CarritoCompra carrito = CarritoCompra();
  bool continuar = true;

  print('SISTEMA DE COMPRAS');
  print('=' * 40);

  while (continuar) {
    print('\nOpciones:');
    print('1.  Agregar producto al carrito');
    print('2.  Ver productos en el carrito');
    print('3.  Ver total de la compra');
    print('4.  Salir');
    stdout.write('Seleccione una opción (1-4): ');
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProductoDesdeInput(carrito);
        break;
      case '2':
        carrito.mostrarCarrito();
        break;
      case '3':
        carrito.imprimirTotal();
        break;
      case '4':
        continuar = false;
        print('\ Gracias por usar el sistema de compras.');
        break;
      default:
        print(' Opción no válida. Intente nuevamente.');
    }
  }
}

// ╔══════════════════════════════════════════════════════════════╗
// ║         FUNCIÓN PARA AGREGAR PRODUCTOS POR CONSOLA           ║
// ╚══════════════════════════════════════════════════════════════╝
void agregarProductoDesdeInput(CarritoCompra carrito) {
  print('\n AGREGAR PRODUCTO');
  print('─' * 40);

  try {
    stdout.write('Código del producto: ');
    String codigo = stdin.readLineSync() ?? '';

    stdout.write('Nombre del producto: ');
    String nombre = stdin.readLineSync() ?? '';

    stdout.write('Categoría: ');
    String categoria = stdin.readLineSync() ?? '';

    stdout.write('Precio: ');
    double precio = double.parse(stdin.readLineSync() ?? '0');

    stdout.write('Cantidad: ');
    int cantidad = int.parse(stdin.readLineSync() ?? '0');

    if (codigo.isEmpty || nombre.isEmpty || categoria.isEmpty) {
      print(' Error: Todos los campos son obligatorios.');
      return;
    }

    if (precio <= 0 || cantidad <= 0) {
      print(' Error: Precio y cantidad deben ser mayores que 0.');
      return;
    }

    var producto = Producto(
      codigo: codigo,
      nombre: nombre,
      categoria: categoria,
      precio: precio,
      cantidad: cantidad,
    );

    print('\n Producto ingresado:');
    producto.mostrarInfo();

    stdout.write('¿Agregar al carrito? (s/n): ');
    String? confirmar = stdin.readLineSync();

    if (confirmar?.toLowerCase() == 's') {
      carrito.agregarProducto(producto);
    } else {
      print(' Producto no agregado.');
    }
  } catch (e) {
    print(' Error: Ingrese valores válidos para precio y cantidad.');
  }
}
