
import React, { useState } from 'react';
import { View, Text, Pressable, StyleSheet } from 'react-native';

export default function App() {
  const [numero, setNumero] = useState(1);

  function jogarDado() {
    const resultado = Math.floor(Math.random() * 20) + 1;
    setNumero(resultado);
  }

  return (
    <View style={styles.container}>
      <Text style={styles.titulo}>Dado de 20 lados</Text>

      <Text style={styles.numero}>{numero}</Text>

      <Text style={styles.texto}>
        Resultado do dado
      </Text>

      <Pressable style={styles.botao} onPress={jogarDado}>
        <Text style={styles.botaoTexto}>Jogar dado</Text>
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#222',
    alignItems: 'center',
    justifyContent: 'center',
  },

  titulo: {
    color: '#fff',
    fontSize: 26,
    fontWeight: 'bold',
    marginBottom: 30,
  },

  numero: {
    color: '#00aaff',
    fontSize: 90,
    fontWeight: 'bold',
  },

  texto: {
    color: '#fff',
    fontSize: 18,
    marginBottom: 30,
  },

  botao: {
    backgroundColor: '#007bff',
    padding: 15,
    borderRadius: 10,
  },

  botaoTexto: {
    color: '#fff',
    fontSize: 18,
    fontWeight: 'bold',
  },
});
