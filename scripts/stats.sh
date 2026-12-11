#!/usr/bin/env bash
set -euo pipefail

NS="znacelles-fr-33"
API="https://abacus.jasoncameron.dev/get/${NS}"
MONTH_KEY=$(date +"%Y_%m")
DAY_KEY=$(date +"%Y_%m_%d")

get_count() {
  local key="$1"
  local res
  res=$(curl -sL --max-time 5 "${API}/${key}" 2>/dev/null || echo "")
  local val
  val=$(echo "$res" | grep -o '"value":[0-9]*' | cut -d':' -f2 || true)
  if [ -z "$val" ]; then
    echo "0"
  else
    echo "$val"
  fi
}

echo "================================================================"
echo "📊 STATISTIQUES EN DIRECT — Z NACELLES (znacelles.fr)"
echo "📅 Date du relevé : $(date '+%d/%m/%Y à %H:%M')"
echo "================================================================"
printf "%-30s | %-11s | %-10s | %-10s\n" "Indicateur global" "Aujourd'hui" "Ce mois" "Total"
echo "----------------------------------------------------------------"
printf "%-30s | %-11s | %-10s | %-10s\n" "👀 Pages vues (visites)" "$(get_count "visites_${DAY_KEY}")" "$(get_count "visites_${MONTH_KEY}")" "$(get_count "visites_total")"
printf "%-30s | %-11s | %-10s | %-10s\n" "👤 Visiteurs uniques" "$(get_count "visiteurs_${DAY_KEY}")" "$(get_count "visiteurs_${MONTH_KEY}")" "$(get_count "visiteurs_total")"
printf "%-30s | %-11s | %-10s | %-10s\n" "📞 Clics appel (07 67...)" "$(get_count "appels_${DAY_KEY}")" "$(get_count "appels_${MONTH_KEY}")" "$(get_count "appels_total")"
printf "%-30s | %-11s | %-10s | %-10s\n" "📩 Devis / Rappels express" "$(get_count "devis_${DAY_KEY}")" "$(get_count "devis_${MONTH_KEY}")" "$(get_count "devis_total")"
echo "================================================================"
printf "%-40s | %-10s | %-10s\n" "Détail par page SEO (11 pages)" "Ce mois" "Total"
echo "----------------------------------------------------------------"
printf "%-40s | %-10s | %-10s\n" "🏠 Accueil (/)" "$(get_count "page_accueil_${MONTH_KEY}")" "$(get_count "page_accueil_total")"
printf "%-40s | %-10s | %-10s\n" "💶 Tarifs (/tarif-location-...)" "$(get_count "page_tarifs_${MONTH_KEY}")" "$(get_count "page_tarifs_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Bordeaux (/location-nacelle-bordeaux/)" "$(get_count "page_bordeaux_${MONTH_KEY}")" "$(get_count "page_bordeaux_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Mérignac (/location-nacelle-merignac/)" "$(get_count "page_merignac_${MONTH_KEY}")" "$(get_count "page_merignac_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Pessac/Talence (/location-nacelle-p...)" "$(get_count "page_pessac_talence_${MONTH_KEY}")" "$(get_count "page_pessac_talence_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Arcachon (/location-nacelle-arcachon/)" "$(get_count "page_arcachon_${MONTH_KEY}")" "$(get_count "page_arcachon_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Libourne/Blaye (/location-nacelle-l...)" "$(get_count "page_libourne_blaye_${MONTH_KEY}")" "$(get_count "page_libourne_blaye_total")"
printf "%-40s | %-10s | %-10s\n" "📍 Gironde (/location-nacelle-gironde/)" "$(get_count "page_gironde_${MONTH_KEY}")" "$(get_count "page_gironde_total")"
printf "%-40s | %-10s | %-10s\n" "🏗️ 47 mètres (/nacelle-grande-hauteur-47m/)" "$(get_count "page_hauteur47m_${MONTH_KEY}")" "$(get_count "page_hauteur47m_total")"
printf "%-40s | %-10s | %-10s\n" "⚡ Électricité (/nacelle-electricite-bt-ht/)" "$(get_count "page_electricite_${MONTH_KEY}")" "$(get_count "page_electricite_total")"
printf "%-40s | %-10s | %-10s\n" "🌳 Élagage/BTP (/nacelle-elagage-toiture...)" "$(get_count "page_elagage_btp_${MONTH_KEY}")" "$(get_count "page_elagage_btp_total")"
echo "================================================================"
