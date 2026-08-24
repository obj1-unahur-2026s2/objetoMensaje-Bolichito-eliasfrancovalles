object rojo {
    method esDeColorFuerte() = true
}
object verde {
    method esDeColorFuerte() = true
}
object celeste {
    method esDeColorFuerte() = false
}
object pardo {
    method esDeColorFuerte() = false
}
object naranja {
    method esDeColorFuerte() = true
}

object cobre {
    method esDeMaterialQueBrilla() = true
}
object vidrio {
    method esDeMaterialQueBrilla() = true
}
object lino {
    method esDeMaterialQueBrilla() = false
}
object madera {
    method esDeMaterialQueBrilla() = false
}
object cuero {
    method esDeMaterialQueBrilla() = false
}

object remera {
    method color() = rojo
    method material() = lino
    method peso() = 800
    method esBrillante() = false
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) {}
    method leGusta(persona) = persona.leGusta(self)
}

object pelota {
    method color() = pardo
    method material() = cuero
    method peso() = 1300
    method esBrillante() = false
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) {}
    method leGusta(persona) = persona.leGusta(self)
}

object biblioteca {
    method color() = verde
    method material() = madera
    method peso() = 8000
    method esBrillante() = false
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) {}
    method leGusta(persona) = persona.leGusta(self)
}

object munieco {
    var property peso = 1500
    method color() = celeste
    method material() = vidrio
    method esBrillante() = true
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) { peso = nuevoPeso }
    method leGusta(persona) = persona.leGusta(self)
}

object placa {
    var property color = rojo
    var property peso = 0
    method material() = cobre
    method esBrillante() = true
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) { color = nuevoColor }
    method cambiarPeso(nuevoPeso) { peso = nuevoPeso }
    method leGusta(persona) = persona.leGusta(self)
}

object arito {
    method color() = celeste
    method material() = cobre
    method peso() = 180
    method esBrillante() = true
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) {}
    method leGusta(persona) = persona.leGusta(self)
}

object banquito {
    var property color = naranja
    var property peso = 1700
    method material() = madera
    method esBrillante() = false
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method cambiarColor(nuevoColor) { color = nuevoColor }
    method cambiarPeso(nuevoPeso) { peso = nuevoPeso }
    method leGusta(persona) = persona.leGusta(self)
}

object cajita {
    var property objetoAdentro = remera

    method color() = rojo
    method material() = cobre
    method peso() = 400 + objetoAdentro.peso()
    method esBrillante() = true
    method esDeColorFuerte() = self.color() == rojo or self.color() == verde or self.color() == naranja
    method esDeMaterialQueBrilla() = self.material() == cobre or self.material() == vidrio
    method guardarAdentro(nuevoObjeto) { objetoAdentro = nuevoObjeto }
    method cambiarColor(nuevoColor) {}
    method cambiarPeso(nuevoPeso) {}
    method leGusta(persona) = persona.leGusta(self)
}
