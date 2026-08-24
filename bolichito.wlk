import cosas.*
import personas.*

object bolichito {
    var property objetoEnVidriera = remera
    var property objetoEnMostrador = pelota

    method esBrillante() = self.objetoEnVidriera().esBrillante() and self.objetoEnMostrador().esBrillante()

    method esMonocromatico() = self.objetoEnVidriera().color() == self.objetoEnMostrador().color()

    method estaEquilibrado() = self.objetoEnMostrador().peso() > self.objetoEnVidriera().peso()

    method tieneAlgoExhibidoDe(colorBuscado) =
        self.objetoEnVidriera().color() == colorBuscado or self.objetoEnMostrador().color() == colorBuscado

    method puedeMejorar() = not self.estaEquilibrado() or self.esMonocromatico()

    method puedeOfrecerleAlgoA(persona) =
        self.objetoEnVidriera().leGusta(persona) or self.objetoEnMostrador().leGusta(persona)
}
