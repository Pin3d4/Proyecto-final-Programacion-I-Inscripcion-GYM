#lang racket/gui

(define ventana-inscripcion
  (new frame%
    [label "Inscripción Ocean Fitness Club"]
      [width 1000][height 700]))

(define precio-nopremium 65000)
(define precio-premium 80000)

(define color-principal (make-object color% 42 76 117))
(define canvas-titulo
  (new canvas%
  [parent ventana-inscripcion]
  [min-width 1000][min-height 100]
  [stretchable-height #f]
  [paint-callback
        (lambda (canvas dc)
        (define ancho-canvas (send canvas get-width))
          (send dc set-brush color-principal 'solid)
          (send dc draw-rectangle 0 0 (send canvas get-width) 100)
          (send dc set-text-foreground "white")
          (send dc set-font (make-object font% 36 'swiss 'normal 'bold))
            (define-values (ancho-texto alto-texto d a)
              (send dc get-text-extent "Ocean Fitness Club"))
          (send dc draw-text "Ocean Fitness Club" (/ (- ancho-canvas ancho-texto)2) 25
        ))]))

(define fuente-subtitulo (make-object font% 24 'swiss 'italic 'normal))

(define fuente-elige-plan (make-object font% 30 'swiss 'normal 'bold))

(define fuente-precio (make-object font% 18 'swiss 'normal 'normal))

(define (crear-franja padre texto) ;modificación reciente, es para reutilizar la franja azul en las otras interfaces
  (new canvas%
    [parent padre]
    [min-height 70]
    [stretchable-height #f]
    [paint-callback
      (lambda (canvas dc)
        (define ancho-canvas (send canvas get-width))
        (send dc set-brush color-principal 'solid)
        (send dc set-pen color-principal 1 'solid)
        (send dc draw-rectangle 0 0 ancho-canvas 70)
        (send dc set-text-foreground "white")
        (send dc set-font (make-object font% 26 'swiss 'normal 'bold))
        (define-values (ancho-texto alto-texto d a)
          (send dc get-text-extent texto))
        (send dc draw-text texto
              (/ (- ancho-canvas ancho-texto) 2)
              (/ (- 70 alto-texto) 2)))]))

(new message%
  [parent ventana-inscripcion]
  [label "Elige un plan"]
  [font fuente-elige-plan]
  [horiz-margin 30]
  [vert-margin 10])

(define img-inscripcion-nopremium 
  (make-object bitmap% "imagen-inscripcion-nopremium.jpg"))
(define img-inscripcion-premium 
  (make-object bitmap% "imagen-inscripcion-premium.jpg"))

(define panel-imagenes-inscripcion
  (new horizontal-panel%
      [parent ventana-inscripcion]
      [alignment '(center top)]))

(define inscripcion-nopremium
  (new vertical-panel%
    [parent panel-imagenes-inscripcion]
      [alignment '(center top)]
      [stretchable-width #f] [stretchable-height #f]
      [horiz-margin 100] [vert-margin 30]))  

  (new message%
    [parent inscripcion-nopremium] 
    [label "Básico"]
    [font fuente-subtitulo])

(define canvas-imagen-nopremium
  (new canvas%
    [parent inscripcion-nopremium]
      [min-width 275] [min-height 275]
        [stretchable-width #f] [stretchable-height #f]
        [horiz-margin 100] [vert-margin 20]
    [paint-callback
      (lambda (canvas dc)
        (send dc set-scale
              (/ 275 (send img-inscripcion-nopremium get-width))
              (/ 275 (send img-inscripcion-nopremium get-height)))
        (send dc draw-bitmap img-inscripcion-nopremium 0 0))]))

(define inscripcion-premium
  (new vertical-panel%
    [parent panel-imagenes-inscripcion]
      [alignment '(center top)]
      [stretchable-width #f]
      [stretchable-height #f]
      [horiz-margin 100]
      [vert-margin 30]))  

  (new message%
    [parent inscripcion-premium] 
    [label "Prémium"]
    [font fuente-subtitulo])

(define canvas-imagen-premium
  (new canvas%
    [parent inscripcion-premium]
      [min-width 275]
      [min-height 275]
        [stretchable-width #f]
        [stretchable-height #f]
        [horiz-margin 100]
        [vert-margin 20]
    [paint-callback
      (lambda (canvas dc)
        (send dc set-scale
              (/ 275 (send img-inscripcion-premium get-width))
              (/ 275 (send img-inscripcion-premium get-height)))
        (send dc draw-bitmap img-inscripcion-premium 0 0))]))

(define etiqueta-precio-nopremium
  (new message%
  [parent inscripcion-nopremium]
  [label (format "COP $~a cada mes" precio-nopremium)]
  [vert-margin 20]
  [font fuente-precio]))

(define etiqueta-precio-premium
  (new message%
  [parent inscripcion-premium]
  [label (format "COP $~a cada mes" precio-premium)]
  [vert-margin 20]
  [font fuente-precio]))
      
(define ventana-inscripcion-nopremium
  (new frame%
    [label "Inscripcion básica"]
    [width 700][height 700]))

(define ventana-inscripcion-premium
  (new frame%
    [label "Inscripcion prémium"]
    [width 700][height 700]))
        
(new button%
  [parent inscripcion-nopremium]
    [label "Suscribirse"]
    [font (make-object font% 18 'swiss 'normal 'bold)]   
    [min-width 165][min-height 60]                                      
    [stretchable-width #f] 
      [callback (lambda (button popup)
        (send ventana-inscripcion show #f)(send ventana-inscripcion-nopremium show #t))])

(new button%
  [parent inscripcion-premium]
    [label "Suscribirse"]
    [font (make-object font% 18 'swiss 'normal 'bold)]   
    [min-width 165][min-height 60]                                     
    [stretchable-width #f] 
      [callback (lambda (button popup)
        (send ventana-inscripcion show #f)(send ventana-inscripcion-premium show #t))])

(send ventana-inscripcion show #t)

; VENTANA INSCRIPCION NO PREMIUM

(crear-franja ventana-inscripcion-nopremium "Rellene el formulario") ;el parent y el texto se meten como argumentos

(define panel-ventana-inscripcion-nopremium ;uy Pineda no había un nombre más largo mano JAJAJAJAJ
  (new vertical-panel%
    [parent ventana-inscripcion-nopremium]
    [alignment '(left top)]
    [horiz-margin 20][vert-margin 20]
    [spacing 10]
))

(define fuente-titulo-inscripcion-nopremium (make-object font% 24 'swiss 'normal 'bold))
(define fuente-secciones-formulario (make-object font% 14 'swiss 'normal 'bold))

(new message%
[parent panel-ventana-inscripcion-nopremium]
[label "Datos personales"]
[font fuente-secciones-formulario])

(define campo-nombre
(new text-field%
    [parent panel-ventana-inscripcion-nopremium]
  [label "Nombre:   "]
  [min-width 300]
  [stretchable-width #f]))

(define campo-apellido
(new text-field%
    [parent panel-ventana-inscripcion-nopremium]
  [label "Apellidos:   "]
  [min-width 300]
  [stretchable-width #f]))

(define campo-edad
(new text-field%
    [parent panel-ventana-inscripcion-nopremium]
  [label "Edad:   "]
  [min-width 65]
  [stretchable-width #f]))

(define campo-cedula
  (new text-field%
    [parent panel-ventana-inscripcion-nopremium]
    [label "Documento de identidad:   "]
    [min-width 200]
    [stretchable-width #f]))

(new message%
[parent panel-ventana-inscripcion-nopremium]
[label "Información de contacto"]
[font fuente-secciones-formulario])

(define campo-correo ;solo para el usuario del correo
  (new text-field%
  [parent panel-ventana-inscripcion-nopremium]
  [label "Correo:   "]
  [min-width 200]
  [stretchable-width #f]))

(define dominio-correo ;el campo no dejaba poner @ así que puse un choice para el dominio para no complicarme la vida
  (new choice%
  [parent panel-ventana-inscripcion-nopremium]
  [label "Dominio:   "]
  [choices '("@gmail.com" "@hotmail.com" "@utp.edu.co")]))

(new message%
[parent panel-ventana-inscripcion-nopremium]
[label "Configuración de membresía"]
[font fuente-secciones-formulario])

(define seleccion-sexo
  (new choice%
    [parent panel-ventana-inscripcion-nopremium]
    [label "Sexo:   "]
    [choices '("Hombre" "Mujer" "Prefiero no decirlo")]))

(define seleccion-plan
  (new choice%
    [parent panel-ventana-inscripcion-nopremium]
    [label "Plazo:    "]
      [choices '("Quincenal" "Mensual" "Trimestral" "Semestral" "Anual")]))

(define check-terminos
  (new check-box% 
    [parent panel-ventana-inscripcion-nopremium] 
    [label "Acepto los términos \n y condiciones"]))

(define ventana-pago-nopremium
  (new frame%
      [label "Pago"]
      [width 800]
      [height 550]))

(define nombre-inscrito "")
(define plan-inscrito "")

(new button%
  [parent panel-ventana-inscripcion-nopremium] 
  [label "Enviar datos"]
    [font (make-object font% 18 'swiss 'normal 'bold)]   
    [min-width 165][min-height 60]
    [stretchable-width #f]
      [callback
        (lambda (b e)
        (define nombre   (string-trim (send campo-nombre get-value)))
        (define apellido (string-trim (send campo-apellido get-value)))
        (define edad     (string->number (string-trim (send campo-edad get-value))))
        (define cedula   (string-trim (send campo-cedula get-value)))
        (define sexo     (send seleccion-sexo get-string-selection))
        (define plan     (send seleccion-plan get-string-selection))
        (define usuario-correo (string-trim (send campo-correo get-value))) ;le quita los espacios al correo escrito
        (define dominio        (send dominio-correo get-string-selection))
        (define correo         (string-append usuario-correo dominio)) ;une el usuario con el dominio y forma el correo completo
      (cond
          [(or (string=? nombre "") (string=? apellido "") (string=? cedula ""))
            (message-box "Error" "Completa nombre, apellido y documento")]
            [(not (and edad (exact-positive-integer? edad) (<= 18 edad 67)))
            (message-box "Error" "La edad debe ser un entero entre 18 y 67")]
            [(not (regexp-match? #px"^[0-9]{6,10}$" cedula)) ;verifica que el documento sean números y que mida de 6 a 10 dígitos
            (message-box "Error" "El documento sólo acepta números\ny debe tener de 6 a 10 dígitos")] ;con \n pa q quede bonito
          [(or (string=? usuario-correo "")
          (regexp-match? #px"[@\\s]" usuario-correo)) ;verifica que el correo escrito no tiene espacios ni @
          (message-box "Error" "Escribe tu correo sin espacios ni @ (ejemplo: luismario.lopz)")]
          [(not (send check-terminos get-value))
            (message-box "Error" "Debes aceptar los términos y condiciones")]
              [else
                (set! nombre-inscrito nombre)
                (set! plan-inscrito plan)
                (send mensaje-total-nopremium set-label
                  (format "Total a pagar:\n $~a" (round (calcular-total plan precio-nopremium))))
                (send mensaje-pago-nopremium-callback set-label             
                  (format "Inscrito: ~a\nPlan: ~a" nombre-inscrito plan-inscrito))
                (with-output-to-file "Datos_inscritos.txt" #:exists 'append
                  (lambda ()
                    (printf "~a,~a,~a,~a,~a,~a,~a\n" nombre apellido edad cedula sexo plan correo)))
              (send ventana-inscripcion-nopremium show #f) (send panel-pago-nopremium reflow-container)
              (send ventana-pago-nopremium show #t)]))])

;ventana pago exitoso 

(define img-pago-exitoso (make-object bitmap% "pago_exitoso.png" 'unknown/alpha)) ;TAMPOCO QUITAR, estoy luchando contra el fondo blanco
;LO QUITÉÉÉ POR FIN, no muevan lo de 'unknown/alpha.


(define escala-pago-exitoso
(/ 200 (max (send img-pago-exitoso get-width) (send img-pago-exitoso get-height))))

(define ventana-pago-exitoso
(new frame%
[label "Pago realizado"]
[width 400] [height 400]))

(define panel-pago-exitoso
(new vertical-panel%
[parent ventana-pago-exitoso]
[alignment '(center center)]
[border 30] ;para que no quede pegado el texto a los bordes
[spacing 15]))

(new canvas%
[parent panel-pago-exitoso]
[style '(transparent)] ;NO QUITAR, le quita el fondo blanco al canvas donde va el PNG
[min-width (round (* escala-pago-exitoso (send img-pago-exitoso get-width)))]
[min-height (round (* escala-pago-exitoso (send img-pago-exitoso get-height)))]
[stretchable-width #f] [stretchable-height #f]
[paint-callback
(lambda (canvas dc)
(send dc set-scale escala-pago-exitoso escala-pago-exitoso)
(send dc draw-bitmap img-pago-exitoso 0 0))])

(new message%
[parent panel-pago-exitoso]
[label "Pago realizado con éxito"]
[font (make-object font% 22 'swiss 'normal 'bold)])

(new message%
[parent panel-pago-exitoso]
[label "Puede salir"]
[font (make-object font% 14 'swiss 'normal 'normal)])

(new button%
[parent panel-pago-exitoso]
[label "Aceptar"]
[font (make-object font% 14 'swiss 'normal 'bold)]
[min-width 165] [min-height 60]
[stretchable-width #f]
[callback (lambda (b e) (exit))])

(define matricula-elegida "")
(define precio-elegido 0)

(crear-franja ventana-inscripcion-premium "Rellene el formulario")

;FORMULARIO PREMIUM

(define panel-ventana-inscripcion-premium
  (new vertical-panel%
    [parent ventana-inscripcion-premium]
    [alignment '(left top)]
    [horiz-margin 20][vert-margin 20]
    [spacing 10]
))

(define fuente-titulo-inscripcion-premium (make-object font% 24 'swiss 'normal 'bold))

(new message%
[parent panel-ventana-inscripcion-premium]
[label "Datos personales"]
[font fuente-secciones-formulario])

(define campo-nombre-premium
(new text-field%
    [parent panel-ventana-inscripcion-premium]
  [label "Nombre:   "]
  [min-width 300]
  [stretchable-width #f]))

(define campo-apellido-premium
(new text-field%
    [parent panel-ventana-inscripcion-premium]
  [label "Apellidos:   "]
  [min-width 300]
  [stretchable-width #f]))

(define campo-edad-premium
(new text-field%
    [parent panel-ventana-inscripcion-premium]
  [label "Edad:   "]
  [min-width 65]
  [stretchable-width #f]))

(define campo-cedula-premium
  (new text-field%
    [parent panel-ventana-inscripcion-premium]
    [label "Documento de identidad:   "]
    [min-width 200]
    [stretchable-width #f]))

(new message%
[parent panel-ventana-inscripcion-premium]
[label "Información de contacto"]
[font fuente-secciones-formulario])

(define campo-correo-premium
  (new text-field%
  [parent panel-ventana-inscripcion-premium]
  [label "Correo:   "]
  [min-width 200]
  [stretchable-width #f]))

(define dominio-correo-premium
  (new choice%
  [parent panel-ventana-inscripcion-premium]
  [label "Dominio:   "]
  [choices '("@gmail.com" "@hotmail.com" "@utp.edu.co")]))

(new message%
[parent panel-ventana-inscripcion-premium]
[label "Configuración de membresía"]
[font fuente-secciones-formulario])

(define seleccion-sexo-premium
  (new choice%
    [parent panel-ventana-inscripcion-premium]
    [label "Sexo:   "]
    [choices '("Hombre" "Mujer" "Prefiero no decirlo")]))

(define seleccion-plan-premium
  (new choice%
    [parent panel-ventana-inscripcion-premium]
    [label "Plazo:    "]
      [choices '("Quincenal" "Mensual" "Trimestral" "Semestral" "Anual")]))

(define check-terminos-premium
  (new check-box% 
    [parent panel-ventana-inscripcion-premium] 
    [label "Acepto los términos \n y condiciones"]))

(new button%
  [parent panel-ventana-inscripcion-premium]
  [label "Enviar datos"]
  [font (make-object font% 18 'swiss 'normal 'bold)]
  [min-width 165][min-height 60]
  [stretchable-width #f]
  [callback
    (lambda (b e)
      (define nombre   (string-trim (send campo-nombre-premium get-value)))
      (define apellido (string-trim (send campo-apellido-premium get-value)))
      (define edad     (string->number (string-trim (send campo-edad-premium get-value))))
      (define cedula   (string-trim (send campo-cedula-premium get-value)))
      (define sexo     (send seleccion-sexo-premium get-string-selection))
      (define plan     (send seleccion-plan-premium get-string-selection))
      (define usuario-correo (string-trim (send campo-correo-premium get-value)))
      (define dominio        (send dominio-correo-premium get-string-selection))
      (define correo         (string-append usuario-correo dominio))
      (cond
        [(or (string=? nombre "") (string=? apellido "") (string=? cedula ""))
          (message-box "Error" "Completa nombre, apellido y documento")]
        [(not (and edad (exact-positive-integer? edad) (<= 18 edad 67)))
          (message-box "Error" "La edad debe ser un entero entre 18 y 67")]
        [(not (regexp-match? #px"^[0-9]{6,10}$" cedula))
          (message-box "Error" "El documento sólo acepta números\ny debe tener de 6 a 10 dígitos")]
        [(or (string=? usuario-correo "")
          (regexp-match? #px"[@\\s]" usuario-correo))
        (message-box "Error" "Escribe tu correo sin espacios ni @ (ejemplo: luismario.lopz)")]
          [(not (send check-terminos-premium get-value))
        (message-box "Error" "Debes aceptar los términos y condiciones")]
      [else
        (set! matricula-elegida "Premium")
        (set! precio-elegido precio-premium)
        (set! nombre-inscrito nombre)                         
        (set! plan-inscrito plan)                             
        (send mensaje-total-nopremium set-label               
              (format "Total a pagar:\n  $~a"
                      (round (calcular-total plan precio-premium))))
        (send mensaje-pago-nopremium-callback set-label      
              (format "Inscrito: ~a\nPlazo: ~a" nombre-inscrito plan-inscrito))
        (with-output-to-file "Datos_inscritos.txt" #:exists 'append
          (lambda ()
            (printf "~a,~a,~a,~a,~a,~a,~a,~a\n"
                    nombre apellido edad cedula sexo plan correo matricula-elegida)))
        (send ventana-inscripcion-premium show #f) (send panel-pago-nopremium reflow-container)
        (send ventana-pago-nopremium show #t)]))])

(define fuente-total-pagar (make-object font% 20 'decorative 'normal 'bold))
(define fuente-mensaje-motivacional (make-object font% 14 'decorative 'italic 'normal))
(define fuente-contenido (make-object font% 20 'decorative 'normal 'bold))

(crear-franja ventana-pago-nopremium "Resumen de pago")

(define panel-pago-nopremium
  (new vertical-panel%
  [parent ventana-pago-nopremium]
  [alignment '(center top)]
    [horiz-margin 20][vert-margin 20]
    [spacing 10]))

(define mensaje-pago-nopremium-callback
  (new message%
    [parent panel-pago-nopremium]
    [label "Inscrito: ?"]
    [auto-resize #t]
    [min-width 500]
    [stretchable-width #f]
    [font fuente-contenido]))

(define mensaje-total-nopremium
  (new message%
    [parent panel-pago-nopremium]
    [label "Total a pagar: ?"]
    [vert-margin 35]
    [auto-resize #t]
    [min-width 500]
    [stretchable-width #f]
    [font fuente-total-pagar]))

(define mensaje-motivacional
(new message%
[parent panel-pago-nopremium]
[label "«Estás a un paso de comenzar tu transformación»"]
[vert-margin 35]
[auto-resize #t]
[min-width 500]
[stretchable-width #f]
[font fuente-mensaje-motivacional]))

(define (calcular-total plan precio-base)
  (cond
    [(string=? plan "Quincenal")  (round (* precio-base 3/5))]
    [(string=? plan "Mensual")    precio-base]
    [(string=? plan "Trimestral") (round (* precio-base 3 19/20))]
    [(string=? plan "Semestral")  (round (* precio-base 6 9/10))]
    [(string=? plan "Anual")      (round (* precio-base 12 17/20))]
    [else 0]))      
      
(new button%
    [parent panel-pago-nopremium]
    [label "Pagar"]
    [font (make-object font% 18 'swiss 'normal 'bold)]
    [min-width 165] [min-height 60]
    [stretchable-width #f]
    [callback (lambda (b e)
      (send ventana-pago-nopremium show #f)
      (send ventana-pago-exitoso show #t))])
