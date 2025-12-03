import { motion } from "framer-motion";
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import { BarChart3, Zap, Wifi, Gauge } from "lucide-react";

export default function Home() {
  return (
    <div className="min-h-screen bg-gray-50 text-gray-900 flex flex-col">
      {/* HEADER */}
      <header className="w-full py-6 px-8 flex justify-between items-center bg-white shadow-sm">
        <h1 className="text-2xl font-bold">SmartEnergy 2025</h1>
        <Button className="rounded-2xl px-6 py-2 text-lg">Commencer</Button>
      </header>

      {/* HERO */}
      <section className="flex-1 flex flex-col justify-center items-center text-center px-6">
        <motion.h2 
          initial={{ opacity: 0, y: 20 }} 
          animate={{ opacity: 1, y: 0 }} 
          transition={{ duration: 0.8 }}
          className="text-5xl font-extrabold mb-4 max-w-3xl"
        >
          Surveille ta consommation d'énergie en temps réel.
        </motion.h2>

        <motion.p
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 1 }}
          className="text-xl text-gray-600 max-w-2xl mb-8"
        >
          Un système intelligent basé sur IoT + IA qui analyse, détecte les gaspillages, et réduit ta facture.
        </motion.p>

        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ duration: 1.2 }}
        >
          <Button className="rounded-2xl px-8 py-4 text-xl">Installer le système</Button>
        </motion.div>
      </section>

      {/* FEATURES */}
      <section className="py-16 px-8 grid grid-cols-1 md:grid-cols-3 gap-8">
        <Card className="rounded-2xl p-4 shadow-md">
          <CardContent className="flex flex-col items-center text-center">
            <Gauge className="w-12 h-12 mb-4" />
            <h3 className="text-xl font-semibold mb-2">Mesures en temps réel</h3>
            <p className="text-gray-600">
              Tension, courant, puissance : visualise tout instantanément depuis ton smartphone.
            </p>
          </CardContent>
        </Card>

        <Card className="rounded-2xl p-4 shadow-md">
          <CardContent className="flex flex-col items-center text-center">
            <Wifi className="w-12 h-12 mb-4" />
            <h3 className="text-xl font-semibold mb-2">Connecté via WiFi</h3>
            <p className="text-gray-600">
              Ton module IoT (ESP32) envoie automatiquement les données vers le cloud sécurisé.
            </p>
          </CardContent>
        </Card>

        <Card className="rounded-2xl p-4 shadow-md">
          <CardContent className="flex flex-col items-center text-center">
            <Zap className="w-12 h-12 mb-4" />
            <h3 className="text-xl font-semibold mb-2">Optimisation intelligente</h3>
            <p className="text-gray-600">
              Détection automatique des gaspillages + recommandations pour réduire la facture.
            </p>
          </CardContent>
        </Card>
      </section>

      {/* CHART PREVIEW */}
      <section className="py-12 px-8 flex flex-col items-center bg-white">
        <h3 className="text-3xl font-bold mb-4">Aperçu de ton Dashboard</h3>
        <p className="text-gray-600 text-lg mb-8 max-w-2xl text-center">
          Un tableau moderne et simple qui te montre ta consommation chaque jour, chaque appareil, et les pics anormaux.
        </p>

        <div className="w-full max-w-3xl h-64 flex items-center justify-center bg-gray-100 rounded-2xl shadow-inner">
          <BarChart3 className="w-24 h-24 opacity-40" />
        </div>
      </section>

      {/* FOOTER */}
      <footer className="py-6 text-center text-gray-600">
        © 2025 SmartEnergy — Créé pour un avenir plus intelligent.
      </footer>
    </div>
  );
}
