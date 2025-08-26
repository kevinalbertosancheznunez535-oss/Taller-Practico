Algoritmo Gestion_de_carrito_de_compra 
	
	// se declaran las variables
	Definir harina, azucar, cafe, arroz, produ, metodo_pago Como Caracter
	Definir cant Como real
	Definir cant_harina, cant_cafe, cant_azucar, cant_arroz Como real
	Definir preciounit, preciototal Como Real
	
	// se inicia stock de productos
	cant_harina = 4
	cant_cafe = 4
	cant_azucar = 4
	cant_arroz = 4
	
	// Variable para controlar si el cliente quiere seguir comprando
	continuar <- "si"
	
	Repetir
		// Menú principal de compra
		Escribir "Bienvenido/a al carrito de compra "
		Escribir "Acontinuacion tenemos un stock en los siguientes productos"
		Escribir "1. harina hay: ", cant_harina
		Escribir "2. azucar hay: ", cant_azucar
		Escribir "3. cafe hay: ", cant_cafe
		Escribir "4. arroz hay: ", cant_arroz
		Escribir "digite la opcion del producto: "
		Leer opcion
		
		// Dependiendo de la opción seleccionada se ejecuta
		segun opcion hacer 
			
			Caso "1": 
				// Valida si hay stock disponible
				si cant_harina = 0 Entonces
					Escribir "Ya no hay stock en el inventario"
				SiNo
					Escribir "perfecto eligio harina"
					
					// Valida cantidad solicitada con el stock
					Repetir
						Escribir "digite cuantos desea llevar stock disponible ", cant_harina
						Leer cant
						si cant > cant_harina Entonces
							Escribir "!!LA CANTIDAD SOBRE PASA EL STOCK DISPONIBLE (", cant_harina, ")"
						FinSi
					Hasta Que cant <= cant_harina
					
					// le resta la cantidad al stock
					cant_harina<- cant_harina - cant
					Escribir "Ahora hay en el stock"
					Escribir cant_harina
					
					// Pide precio y calcula el subtotal
					Escribir "Digite en cuanto esta la harina"
					Leer preciounit
					subtotal<- cant * preciounit
				FinSi
				
			Caso "2": 
				// Valida si hay stock disponible
				si cant_azucar = 0 Entonces
					Escribir "Ya no hay stock en el inventario"
				SiNo
					Escribir "perfecto eligio azucar"
					
					// Valida la cantidad solicitada 
					Repetir
						Escribir "digite cuantas desea llevar stock disponible ", cant_azucar
						Leer cant
						si cant > cant_azucar Entonces
							Escribir "!!LA CANTIDAD SOBRE PASA EL STOCK DISPONIBLE (", cant_azucar, ")"
						FinSi
					Hasta Que cant <= cant_azucar
					
					// le resta al stock
					cant_azucar<- cant_azucar- cant
					Escribir "Ahora hay en el stock"
					Escribir cant_azucar
					
					// pide el precio y calcula el subtotal
					Escribir "Digite en cuanto esta el azucar"
					Leer preciounit
					subtotal<- cant * preciounit
				FinSi
				
			Caso "3": 
				// Valida si hay stock disponible
				si cant_cafe = 0 Entonces
					Escribir "Ya no hay stock en el inventario"
				SiNo
					Escribir "perfecto eligio cafe"
					
					// Valida la cantidad solicitada
					Repetir
						Escribir "digite cuantos desea llevar stock disponible ", cant_cafe
						Leer cant
						si cant > cant_cafe Entonces
							Escribir "!!LA CANTIDAD SOBRE PASA EL STOCK DISPONIBLE (", cant_cafe, ")"
						FinSi
					Hasta Que cant <= cant_cafe
					
					// le resta al stock
					cant_cafe<- cant_cafe - cant
					Escribir "Ahora hay en el stock"
					Escribir cant_cafe
					
					// Pide el precio y calcula el subtotal
					Escribir "Digite en cuanto esta el cafe"
					Leer preciounit
					subtotal<- cant * preciounit
				FinSi
				
			Caso "4":
				// Valida el stock disponible
				si cant_arroz = 0 Entonces
					Escribir "Ya no hay stock en el inventario"
				SiNo
					Escribir "perfecto eligio arroz"
					
					// Valida la cantidad solicitada 
					Repetir
						Escribir "digite cuantos desea llevar stock disponible ", cant_arroz
						Leer cant
						si cant > cant_arroz Entonces
							Escribir "!!LA CANTIDAD SOBRE PASA EL STOCK DISPONIBLE (", cant_arroz, ")"
						FinSi
					Hasta Que cant <= cant_arroz
					
					// le resta al stock
					cant_arroz<- cant_arroz - cant
					Escribir "Ahora hay en el stock"
					Escribir cant_arroz
					
					// Pide el precio y calcula el subtotal
					Escribir "Digite en cuanto esta el arroz"
					Leer preciounit
					subtotal<- cant * preciounit
				FinSi
				
				// si elige no, se sale del bucle Repetir
				continuar <- "no"
		FinSegun
		
		// Se Calcula el total con IVA
		preciototal<- preciototal + subtotal
		precio_iva <- preciototal * 0.19
		precio_total_iva<- precio_iva + preciototal
		
		// Pregunta si quiere seguir comprando
		Escribir "desea comprar algun otro producto"
		Leer continuar
	Hasta Que continuar = "no" o continuar= "NO"
	
	// Seleccion de método de pago
	Escribir "Con que metodo desea pagar: "
	Escribir "1. Tarjeta "
	Escribir "2. Efectivo"
	Escribir "3. Transferencia"
	Leer metodo_pago
	
	segun metodo_pago Hacer
		Caso "1" :
			// Pago con tarjeta (5% de descuento)
			si metodo_pago = "1" Entonces
				Escribir "Perfecto por pagar con Tarjeta tiene un 5% de descuento"
				precio_descuento<- precio_total_iva * 0.05 
				total_descuento <- precio_total_iva - precio_descuento
				Escribir total_descuento " precio con descuento"
			SiNo
				Escribir "¡¡¡ERROR ESTE METODO DE PAGO NO ESTA EN NUESTRAS PLATAFORMAS!!!"
			FinSi
			
		Caso "2" :
			// Pago en efectivo (10% de descuento)
			si metodo_pago = "2" Entonces
				Escribir "Perfecto por pagar en efectivo tiene un 10% de descuento"
				precio_descuento<- precio_total_iva * 0.10
				total_descuento <- precio_total_iva - precio_descuento
			SiNo
				Escribir "¡¡¡ERROR ESTE METODO DE PAGO NO ESTA EN NUESTRAS PLATAFORMAS!!!"
			FinSi
			
		Caso "3" :
			// Pago por transferencia (sin descuento)
			si metodo_pago = "3" Entonces
				Escribir "Perfecto como su pago es por transferencia no se aplicara un descuento"
			SiNo
				Escribir "¡¡¡ERROR ESTE METODO DE PAGO NO ESTA EN NUESTRAS PLATAFORMAS!!!"
			FinSi
	FinSegun
	
	// Digita la factura final
	Escribir "--------------Factura---------------"
	Escribir "Precio total sin iva y descuento: ", preciototal
	Escribir "Precio con iva ", precio_total_iva
	Escribir "Precio con descuento ", total_descuento
	Escribir "Gracias por hacer sus compras"
	
FinAlgoritmo
