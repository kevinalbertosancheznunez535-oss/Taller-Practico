Algoritmo Calculadora_geometrica_interactiva
	// se definen variables
	definir area, volumen Como real 
	definir opcion1 Como caracter
	definir triangulo, esfera, rectangulo, cilindro, circulo, cono Como Caracter
	definir segfigura Como caracter
	definir continuar Como caracter
	
	// inicio de variables de control
	segfigura <- "" 
	continuar <- "si"
	
	// Bienvenida
	Escribir "Hola bienvenidoª a su calculadora de operaciones geometricas "
	Escribir "Ahora digita la opcion: "
	Escribir "    1. area"
	Escribir "    2. volumen"
	leer opcion1
	
	// Repite hasta que el usuario ya no quiera continuar
	repetir 
		// Menú de figuras geométricas
		Escribir "¿De qué figura geometrica desea el resultado del Área o el Volumen?"
		Escribir "digite la opcion:"
		Escribir "1. triangulo "
		escribir "2. esfera "
		Escribir "3. rectangulo "
		Escribir "4. cilindro "
		Escribir "5. circulo "
		Escribir "6. cono "
		leer segfigura   // El usuario elige la figura
		
		// ya seleccionada la figura elegida se ejecuta
		Segun segfigura hacer 
			
				// ----- TRIANGULO -----
			caso "1" :
				si opcion1 ="1" Entonces // Si pide area
					escribir "digite la base del triangulo" 
					leer base
					Escribir "digite la altura del triangulo"
					leer altura
					escribir "Este es el resultado del area del triangulo: "
					area <- (base * altura) / 2
					Escribir area 
				SiNo
					Si opcion1= "2"entonces  // Si pide volumen
						escribir "digite el area de la base del triangulo" 
						leer areab
						Escribir "digite la altura del triangulo"
						leer altura
						Escribir "Este es el volumen del triangulo"
						volumen <- areab * altura
						Escribir volumen
					SiNo
						Escribir "esta por fuera del rango"
					FinSi
				FinSi
				
				// ----- ESFERA -----
			caso "2" :
				si opcion1 = "1" Entonces  // si pide area de la esfera
					escribir "digite el radio de la esfera" 
					leer radio
					escribir "Este es el resultado del area de la esfera: "
					area <- 4 * PI * radio^2
					Escribir area 
				SiNo
					Si opcion1="2" Entonces // si pide Volumen de la esfera
						escribir "digite el radio de la esfera" 
						leer radio
						Escribir "Este es el volumen de la esfera"
						volumen <- (4/3) * PI * radio^3
						Escribir volumen
					SiNo
						Escribir "esta por fuera del rango"
					FinSi
				FinSi
				
				// ----- RECTANGULO -----
			caso "3" :
				si opcion1 = "1" Entonces
					escribir "digite la base del rectangulo" 
					leer base
					Escribir "digite la altura del rectangulo"
					leer altura
					escribir "Este es el resultado del area del rectangulo: "
					area <- (base * altura)
					Escribir area 
				SiNo
					Si opcion1="2" Entonces
						escribir "El rectangulo es figura bidimensional, no tiene volumen" 
					SiNo
						Escribir "esta por fuera del rango"
					FinSi
				FinSi
				
				// ----- CILINDRO -----
			caso "4" :
				si opcion1 = "1" Entonces  // si pide Area del cilindro
					escribir "digite el radio del cilindro" 
					leer radio
					Escribir "digite la altura del cilindro"
					leer altura
					escribir "Este es el resultado del area del cilindro: "
					area <- 2* PI * radio * (radio + altura)
					Escribir area 
				SiNo
					Si opcion1="2" Entonces  // si pide Volumen del cilindro
						escribir "digite el radio del cilindro" 
						leer radio
						Escribir "digite la altura del cilindro"
						leer altura
						Escribir "Este es el resultado del volumen del cilindro"
						volumen <- PI * radio^2 * altura
						Escribir volumen
					SiNo
						Escribir "esta por fuera del rango"
					FinSi
				FinSi
				
				// ----- CÍRCULO -----
			caso "5" :
				si opcion1 = "1" Entonces  // si pide Area del círculo
					escribir "digite el radio del circulo" 
					leer radio
					escribir "Este es el resultado del area del circulo: "
					area <- PI * radio^2
					Escribir area 
				SiNo
					Si opcion1="2" Entonces  // si pide Volumen que no existe
						escribir "El circulo no tiene volumen ya que es una figura plana bidimensional"
					SiNo
						Escribir "esta por fuera del rango"
					FinSi
				FinSi
				
				// ----- CONO -----
			caso "6":
				si opcion1 = "1" Entonces  // si pide Area del cono
					escribir "digite el radio del cono" 
					leer radio
					Escribir "digite la altura del cono"
					leer altura
					escribir "Este es el resultado del area del cono: "
					area <- 2* PI * radio * (radio + altura)
					Escribir area 
				SiNo
					Si opcion1= "2" Entonces // si pide Volumen del cono
						escribir "digite el radio del cono" 
						leer radio
						Escribir "digite la altura del cono"
						leer altura
						Escribir "Este es el volumen del cono"
						volumen <- 1/3 * PI * radio^2 * altura
						Escribir volumen
					SiNo
						Escribir"Esta por fuera del rango"
					FinSi
				FinSi
		FinSegun
		
		// Pregunta si quiere seguir
		Escribir "¿Desea saber el resultado de otra figura geometrica?"
		leer continuar
	Hasta Que continuar = "no" o continuar = "NO"
	
	// Despedida
	Escribir "Gracias por utilizar nuestros servicios"
FinAlgoritmo