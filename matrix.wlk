object neo{
    var energia = 100
    method energia(){
        return energia
    }
    method esElElegido(){
        return true
    }
    method saltar(){
        energia = energia * 0.5
    }
    method vitalidad(){
        return energia * 0.1 
    }
    method subirALaNave(){
        nave.subirA(self)
    }
    method bajarDeLaNave(){
        nave.bajarA(self)
    }
}


object morfeo{
    var vitalidad = 8
    var estaCansado = false
    method esElElegido(){
        return false
    }
    method saltar(){
        vitalidad = 0.max(vitalidad-1)
        estaCansado = not estaCansado
    }
    method vitalidad(){
        return vitalidad
    }
    method subirALaNave(){
        nave.subirA(self)
    }
    method bajarDeLaNave(){
        nave.bajarA(self)
    }
}

object triniti{
    method vitalidad(){
        return 0
    }
    method esElElegido(){
        return false
    }
    method saltar(){

    }
    method subirALaNave(){
        nave.subirA(self)
    }
    method bajarDeLaNave(){
        nave.bajarA(self)
    }
}

object nave{
  const property pasajeros = [neo, morfeo, triniti]
  method subirA(unPasajero){
    if(self.estaEnLaNave(unPasajero)){
        self.error("el pasajero ya esta en la nave")
    }
    pasajeros.add(unPasajero)
  }
  method bajarA(unPasajero){
    if(!self.estaEnLaNave(unPasajero)){
        self.error("el pasajero no esta en la nave")
    }
    pasajeros.remove(unPasajero)
  }
  method estaEnLaNave(unPasajero){
    return pasajeros.contais(unPasajero)
  }
  method elDeMayorVitalidad(){
    return pasajeros.max({p => p.vitalidad()})
  }
  method estaElElegido(){
    return pasajeros.any({p => p.esElElegido()})
  }
  method cantidadDePasajeros(){
    return pasajeros.size()
  }
  method chocar(){
    pasajeros.forEach({p => p.saltar()})
    // posible pasajeros.forEach({p => self.bajarA(p)})
    pasajeros.clear()
  }
  method acelerar(){
    self.losQueNoSonElElegido().forEach({p => p.saltar()})
  }
  method losQueNoSonElElegido(){
    return pasajeros.filter({p => !p.esElElegido()})
  }
  method estaEquilibrada(){
    return self.elDeMayorVitalidad().vitalidad() <= self.elDeMenorVitalidad().vitalidad()*2
  }
  method elDeMenorVitalidad(){
    return pasajeros.min({p => p.vitalidad()})
  }
  method pasajerosValiosos(){
    return pasajeros.filter({p => p.vitalidad() >= 5})
  }
  method hayAlgunosAlHorno(){
    return pasajeros.any({p => p.vitalidad() == 0})
  }
  method todosPuedenContraUnAgente(){
    return pasajeros.all({p => p.vitalidad() > 2})
  }
  method vitalidadPromedio(){
    return pasajeros.average({p => p.vitalidad()})
  }
  method cuantosTienenVitalidadPar(){
    return pasajeros.count({p => p.vitalidad().even()})
  }
  method simulacroDeCombate(){
    pasajeros.forEach({p => p.saltar() p.saltar() p.saltar()})
  }
  method vitalidadesDePasajeros(){
    return pasajeros.map({p => p.vitalidad()})
  }
  method ordenarDeMenorAMayorVitalidad(){
    pasajeros.sortBy({p1, p2 => p1.vitalidad() < p2.vitalidad()})
  }
}
