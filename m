From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kdePackages.plasma6: 6.0.4 -> 6.0.5
Date: Tue, 21 May 2024 18:11:04 +0000
Message-ID: <313448.patch.f8d18977df6e@nixpkgs.nixlore.dev>
In-Reply-To: <313448@nixpkgs.nixlore.dev>
References: <313448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313448/commits/f8d18977df6eda5e2c4a49522b1762d75ba3db93
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 386 ++++++++++++-------------
 1 file changed, 193 insertions(+), 193 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index f9818a2e5abb..5ff7a54f873b 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,317 +1,317 @@
 {
   "bluedevil": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/bluedevil-6.0.4.tar.xz",
-    "hash": "sha256-jFYW3z/rI8C2Y77aOvCaYvZnPbD/6KyLOJiLNNUPfow="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/bluedevil-6.0.5.tar.xz",
+    "hash": "sha256-mJHTxteC62ofaevsRO0PSG8sfrkKIUOU0rbMbq/1psc="
   },
   "breeze": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/breeze-6.0.4.tar.xz",
-    "hash": "sha256-kRl5iJGROVwzMhngkJAgjGWPlDuZU+Qg/GKSQv1eXHY="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/breeze-6.0.5.tar.xz",
+    "hash": "sha256-8kndRGT02mtoGvXE/Q6BF4EnKUstRBE087EOJwP1c3Q="
   },
   "breeze-grub": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/breeze-grub-6.0.4.tar.xz",
-    "hash": "sha256-lZDLSj8GgCGMQkrhd0uANmOQ0Mxktq+G6+cuAqPd31A="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/breeze-grub-6.0.5.tar.xz",
+    "hash": "sha256-w9+KYNSYv0WYvGwW1hmnVxdQRnPB9Q9YHN+aZ428f+I="
   },
   "breeze-gtk": {
-    "version": "6.0.4.1",
-    "url": "mirror://kde/stable/plasma/6.0.4/breeze-gtk-6.0.4.1.tar.xz",
-    "hash": "sha256-QHjlwUDWoBq2WRgz+bNC2rTf8rUyHYXJTX1KLST6i2I="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/breeze-gtk-6.0.5.tar.xz",
+    "hash": "sha256-Uez1bnWimp5P26cG9MKE2W+YsPGLCqnYZkIYw22UuRI="
   },
   "breeze-plymouth": {
-    "version": "6.0.4.1",
-    "url": "mirror://kde/stable/plasma/6.0.4/breeze-plymouth-6.0.4.1.tar.xz",
-    "hash": "sha256-9zZpOOzu2kKPYyoq2trKBFhGzF7Nb+LBXZ+0JM9j/ks="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/breeze-plymouth-6.0.5.tar.xz",
+    "hash": "sha256-/hcQ+oYSTOCvENFgXMN1cW0/LP6aT87X9PSg6lhYBr4="
   },
   "discover": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/discover-6.0.4.tar.xz",
-    "hash": "sha256-oFaw24l2LhfPR0P1oavkZWhQ2y1VJ7xzLPYYDcjVGqg="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/discover-6.0.5.tar.xz",
+    "hash": "sha256-lEygP+Ex4OkveVsy5Of8cUyaWfwYpLvan1BAjQxq85U="
   },
   "drkonqi": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/drkonqi-6.0.4.tar.xz",
-    "hash": "sha256-4O567rzFGICNTifxmv6VnuzvLVSm0Mh23nSxk2XsNxA="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/drkonqi-6.0.5.tar.xz",
+    "hash": "sha256-EBX5rXNMxOULEK0kNqYGYddLDex0hyW+kIIQMzMCmF0="
   },
   "flatpak-kcm": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/flatpak-kcm-6.0.4.tar.xz",
-    "hash": "sha256-OcWhy7sSusqAFLcscN8BZHyrtix9BMJvzqEfiRSJWE0="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/flatpak-kcm-6.0.5.tar.xz",
+    "hash": "sha256-dBuUbAfQ1OUJ+M8pabIx5fNxAg1y+idqb35hY80nDOM="
   },
   "kactivitymanagerd": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kactivitymanagerd-6.0.4.tar.xz",
-    "hash": "sha256-LM1qBGdzIq36oBETAXnU7903CEIreYxP4+Zk9JozrC8="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kactivitymanagerd-6.0.5.tar.xz",
+    "hash": "sha256-We+Wj6CZDteuxmgr28jFHfEiSil5NAhMRjBgvJFv4J4="
   },
   "kde-cli-tools": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kde-cli-tools-6.0.4.tar.xz",
-    "hash": "sha256-OdbpPuLidNOkuHjUa3Yb58szjuJhMl8ybOKRoOyVrm0="
-  },
-  "kdecoration": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kdecoration-6.0.4.tar.xz",
-    "hash": "sha256-D+U/FjLz+oa8TT6EPvySFrKiVwIKflWrV59WueRb1X4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kde-cli-tools-6.0.5.tar.xz",
+    "hash": "sha256-wAJ64E5pHGkuGowFZdZ3n7Nuyw16949mY7kjD0WBso8="
   },
   "kde-gtk-config": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kde-gtk-config-6.0.4.tar.xz",
-    "hash": "sha256-/VSRwrDoh9wgThZhrH82TywJZQhc5PUPoihX4O0oXb0="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kde-gtk-config-6.0.5.tar.xz",
+    "hash": "sha256-tCKWn3sid9g9eppm25m5mcA8sKtKUDHgCwzN77pX74M="
+  },
+  "kdecoration": {
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kdecoration-6.0.5.tar.xz",
+    "hash": "sha256-CjxRYcA+i6ED/BCWarveKY3pjiXJRaJK4IpTmnhnAiQ="
   },
   "kdeplasma-addons": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kdeplasma-addons-6.0.4.tar.xz",
-    "hash": "sha256-bS1t9HdbppObQ7Q4196asfxhGiEqfu30cN5NVphrOxg="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kdeplasma-addons-6.0.5.tar.xz",
+    "hash": "sha256-kRr0dUhzwXwcp9SfBmnePjhoWLCa3ygng7nFUQV2upU="
   },
   "kgamma": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kgamma-6.0.4.tar.xz",
-    "hash": "sha256-NEXh2trK2AatIPwAi3TagI85ctGLsry++0bmTnCOvqQ="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kgamma-6.0.5.tar.xz",
+    "hash": "sha256-ZZ3rZG/aFwONRUhpjHrEsIwSZgYjt411Q3pgbWp7rTY="
   },
   "kglobalacceld": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kglobalacceld-6.0.4.tar.xz",
-    "hash": "sha256-kUe/JywvjU42U+S1GKF2o2EnYOReYHhbz4fo09ybhdI="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kglobalacceld-6.0.5.tar.xz",
+    "hash": "sha256-LJs5HA4/kbuLMgApx7l/yBZmWIghBtHfmtRBYAiU/K4="
   },
   "kinfocenter": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kinfocenter-6.0.4.tar.xz",
-    "hash": "sha256-WvGrf9XFT5UiFTe9TukT36Bn3f86HLS11IbeU5pIJo4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kinfocenter-6.0.5.tar.xz",
+    "hash": "sha256-v08sYnJC2CeGcwbE6IR5bH1finoqKURKSUwqytXIiXM="
   },
   "kmenuedit": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kmenuedit-6.0.4.tar.xz",
-    "hash": "sha256-LUXBUbrwQI+7nXbhWLqxuFxTmVrzGTNuQkS4e1/W5cg="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kmenuedit-6.0.5.tar.xz",
+    "hash": "sha256-mqHTlyTLoee49t7YxJCs3+EVmO02jCjpqoZXJpjjWfg="
   },
   "kpipewire": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kpipewire-6.0.4.tar.xz",
-    "hash": "sha256-oXRC+09xnxVN4QFYudoHkamkt9otC2+CMD+zt6L0aDY="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kpipewire-6.0.5.tar.xz",
+    "hash": "sha256-QyfaJDUYbpBlPIcN5zCCp+X7YdE+BqUXywIfHVa30tY="
   },
   "kscreen": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kscreen-6.0.4.tar.xz",
-    "hash": "sha256-aNA9i7KFvVk5bGQX70m/AFGHT43iVqi6rGryT43PgAA="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kscreen-6.0.5.tar.xz",
+    "hash": "sha256-7e2LVYFn2JopqDCnvTx9aSs2XaUpx7blnr2t65Fqk/A="
   },
   "kscreenlocker": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kscreenlocker-6.0.4.tar.xz",
-    "hash": "sha256-PBiobSYN8IHcLLzrqixchRqclXcZxeEtQwBPx8Mt69U="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kscreenlocker-6.0.5.tar.xz",
+    "hash": "sha256-W7lKKg1pzOt+1O/L94a1M4hWfVEKQQ/Z0BvpE9KxY9A="
   },
   "ksshaskpass": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/ksshaskpass-6.0.4.tar.xz",
-    "hash": "sha256-6tZPEioyTzF6WABxBZbP4yOfiPmK5HuEl83a8K77NEY="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/ksshaskpass-6.0.5.tar.xz",
+    "hash": "sha256-bfDu70OgQesabXG6Uk/qxX/B9IrrRFQDZvEkBMxJhrw="
   },
   "ksystemstats": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/ksystemstats-6.0.4.tar.xz",
-    "hash": "sha256-pKGiCjLue0sD1Pm0o8AcRchb6tbcEyG2g20udxOzh/o="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/ksystemstats-6.0.5.tar.xz",
+    "hash": "sha256-vcb6lcC02tkhDHp3NOHCM7xAjwn8r0lhunCa/6H9QoQ="
   },
   "kwallet-pam": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kwallet-pam-6.0.4.tar.xz",
-    "hash": "sha256-gGqL0NocebcAHizPD1Iitk3xn/uWDy24mxHk9NWpqYE="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kwallet-pam-6.0.5.tar.xz",
+    "hash": "sha256-JcYRKOrvtWPlAFR/ZQvik+dRJu1fwvrFdO9AzMv9ANs="
   },
   "kwayland": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kwayland-6.0.4.tar.xz",
-    "hash": "sha256-QkMuJkTEuZeFTp/0j6f65fbMURepbyPGC1sc8rgr53o="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kwayland-6.0.5.tar.xz",
+    "hash": "sha256-qLiEEdKtlJfifW29ldZH3l6+YxRWHnqNk1/Xmy/nroQ="
   },
   "kwayland-integration": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kwayland-integration-6.0.4.tar.xz",
-    "hash": "sha256-4gPb0gYPoPk0MTb3Y6lV89oQpOpGUEW8ofMEh7CeFeo="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kwayland-integration-6.0.5.tar.xz",
+    "hash": "sha256-sW30rZhRJCo5OHTC1TUgKXMkfduovhP9lZi+hhapoEU="
   },
   "kwin": {
-    "version": "6.0.4.1",
-    "url": "mirror://kde/stable/plasma/6.0.4/kwin-6.0.4.1.tar.xz",
-    "hash": "sha256-Vv+zf6NuEPBY7FSZxoWPayEQW1asfXBAeSHwY7xLyzY="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kwin-6.0.5.tar.xz",
+    "hash": "sha256-JC59IQUp7GMbxf4/4KEXo9HU7bHdOmRKr9UIkxL4sNc="
   },
   "kwrited": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/kwrited-6.0.4.tar.xz",
-    "hash": "sha256-iYAp+/GVwXDZ5eFDYo1tIogZMA+SAZ6rPBOAQtMfFTo="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/kwrited-6.0.5.tar.xz",
+    "hash": "sha256-EKtotq1K/3451YlgdNusEGgNDfk/BKzy8tFaPYV/Q1k="
   },
   "layer-shell-qt": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/layer-shell-qt-6.0.4.tar.xz",
-    "hash": "sha256-QyyIZjB84boUw8/aWseXb+XgnkWk+gs1zJbkZ+lLBiY="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/layer-shell-qt-6.0.5.tar.xz",
+    "hash": "sha256-vWv3PcebVh3TjB/HjDc7LvS532nWqCfjBdAREJ2RosI="
   },
   "libkscreen": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/libkscreen-6.0.4.tar.xz",
-    "hash": "sha256-QGko2isD8l5qt8jkQF6Ptn4SYHiRnYKG+kfzaJ+1q1c="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/libkscreen-6.0.5.tar.xz",
+    "hash": "sha256-Aad1afNy01TBcqI/LU4GYXAcAk5E2XKXGxRnNeFq4dk="
   },
   "libksysguard": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/libksysguard-6.0.4.tar.xz",
-    "hash": "sha256-VmrC8GAwEokrIpGqbUZjsG6mVMPbNm9lpZ4yUDv6jeo="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/libksysguard-6.0.5.tar.xz",
+    "hash": "sha256-ypVPW7V3AL0UuuMjOoIJTqadMiccw+3W0yvPONsj4Xc="
   },
   "libplasma": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/libplasma-6.0.4.tar.xz",
-    "hash": "sha256-YcLBSEVsuXx8EEcRtWz/AQv+V4XD8QxbZayASjNG/XQ="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/libplasma-6.0.5.tar.xz",
+    "hash": "sha256-01dlwDmQHnObAU/5JkDGzUpNhSTCb+TQC9E00WqwzNI="
   },
   "milou": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/milou-6.0.4.tar.xz",
-    "hash": "sha256-HIw+BEnhDcfHfPkF6qbH4E3mA2u7hGKbIqE63EI84f8="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/milou-6.0.5.tar.xz",
+    "hash": "sha256-cI4YtbQkmFoWdQfptZNN6TxlrK8vUkRmMS0JUV64Qs8="
   },
   "ocean-sound-theme": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/ocean-sound-theme-6.0.4.tar.xz",
-    "hash": "sha256-OgmXNgFb92gk/qaGBEJNCsyvVoQGh8GGds9gAnOkCZk="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/ocean-sound-theme-6.0.5.tar.xz",
+    "hash": "sha256-YBXzkxp0E0/dfu9cfHWS74t0D8wITXcm+N+ZPcUon2s="
   },
   "oxygen": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/oxygen-6.0.4.tar.xz",
-    "hash": "sha256-kVDgCYmnLP81u0bFrJryXKvO5MwYKZyL5we+6ExeVG8="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/oxygen-6.0.5.tar.xz",
+    "hash": "sha256-flQ3LW/ca3Nz2UjZSJ8+lLRXpvIqjwD26t4zzYPOgCI="
   },
   "oxygen-sounds": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/oxygen-sounds-6.0.4.tar.xz",
-    "hash": "sha256-4p++hTBBMqrrnWVBni5w9DyN7wzkcHgZUJ11QBkcoxk="
-  },
-  "plasma5support": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma5support-6.0.4.tar.xz",
-    "hash": "sha256-UTUfrsaTG0aWF4vUnZ5gvJ3iw/PRD/CrOFSuPZApdaE="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/oxygen-sounds-6.0.5.tar.xz",
+    "hash": "sha256-azR0er1oOQF9DqzB1SyFtSbbtnggH8TMNxknhnElOVI="
   },
   "plasma-activities": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-activities-6.0.4.tar.xz",
-    "hash": "sha256-yDjDpxkZa6Bu09cYs/TfhBTifIR+IG/KoxBZWb55320="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-activities-6.0.5.tar.xz",
+    "hash": "sha256-iBGHa8aQJ47NczsjOsRepPuwa8GmLZ4XuSaKpNBeplg="
   },
   "plasma-activities-stats": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-activities-stats-6.0.4.tar.xz",
-    "hash": "sha256-hs5jZ0/Vw1WtE6J1Umvqd0pKjGGfMjGg6thWVZGz7ws="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-activities-stats-6.0.5.tar.xz",
+    "hash": "sha256-16qv+XsfDDyUGxNKM/d9la8JXLsaZO/nQdev0VyYe18="
   },
   "plasma-browser-integration": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-browser-integration-6.0.4.tar.xz",
-    "hash": "sha256-LBA0/4Q56DMES8cAJc5C2elJ4OpJg+ofQc30LRigKxc="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-browser-integration-6.0.5.tar.xz",
+    "hash": "sha256-MNzpVeJ6p2VsgnWCQK3umPJ3NglrwPgyodEDTM8+5Bg="
   },
   "plasma-desktop": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-desktop-6.0.4.tar.xz",
-    "hash": "sha256-hiFSrpcefS5NwHzF+DDvEhMZ4W+OgpnUB0lOcwz9xb4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-desktop-6.0.5.tar.xz",
+    "hash": "sha256-XZABuuoy41BVM3Zn8gTijyBuvMqgoXLg8QlCa6gELs8="
   },
   "plasma-disks": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-disks-6.0.4.tar.xz",
-    "hash": "sha256-/S9dIwPDFG7KLvB1FPLQIACjftiZofnRf/A2f4fNT8A="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-disks-6.0.5.tar.xz",
+    "hash": "sha256-Mh7C8xdwQiOZcnjvS/O5zwEuL/rsWo1X5X/qxoFOOtg="
   },
   "plasma-firewall": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-firewall-6.0.4.tar.xz",
-    "hash": "sha256-vS8X7kWlz3COMXKGPmcXfZRtqbEkrhD7Yl+NPvASQ64="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-firewall-6.0.5.tar.xz",
+    "hash": "sha256-C1LnQTzHRdl7sWo4rEBhL/t9x+QyPhVvoX2SNCXEsw4="
   },
   "plasma-integration": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-integration-6.0.4.tar.xz",
-    "hash": "sha256-7vXCHuQ+76EDQSakXSs02pZ6+Bz5IanCpDFKT7JziRM="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-integration-6.0.5.tar.xz",
+    "hash": "sha256-f4FoP/j4puI9XJjps/O8PWOKvU3K1OQNJ0RsACkAT/A="
   },
   "plasma-mobile": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-mobile-6.0.4.tar.xz",
-    "hash": "sha256-XXFKfLWU5H6r7Z3ceqdfJGfQ0wLZG2a5SWarjMnEmvw="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-mobile-6.0.5.tar.xz",
+    "hash": "sha256-hx0BuUCuMPHjzxt0jWaoluRa473G1rHodfKMlWTwVpQ="
   },
   "plasma-nano": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-nano-6.0.4.tar.xz",
-    "hash": "sha256-WUy1C4CVPb7D135Rvmb765gy0D75543JLKR0e/sBb28="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-nano-6.0.5.tar.xz",
+    "hash": "sha256-F4dSBUjZukxoajwhuvM7pxdmGeYOcOjOvuymQcPFlgE="
   },
   "plasma-nm": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-nm-6.0.4.tar.xz",
-    "hash": "sha256-ZFGdnQX8tPhce5xHCMxvUQ4o/cJyttDip6HvwDiIxt8="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-nm-6.0.5.tar.xz",
+    "hash": "sha256-LFK3WpYe/Quf2e86bOtPS8U53p763DoMAIeZ12+U+Oc="
   },
   "plasma-pa": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-pa-6.0.4.tar.xz",
-    "hash": "sha256-MprRwyZ5hFm+qxReztQ+buliN42VKZwaZPWpKeq9pgE="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-pa-6.0.5.tar.xz",
+    "hash": "sha256-7L87tAcggJSByraFfnwbNDaKE50RYrAM1GssxjzZqsQ="
   },
   "plasma-sdk": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-sdk-6.0.4.tar.xz",
-    "hash": "sha256-a6LOS9QLdVTvMuw3VD+2JozDyx8WDZmfTPCWjf1Vseg="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-sdk-6.0.5.tar.xz",
+    "hash": "sha256-EeVgkilQMQvf9UmfibMWE9Tr4HBW7FeDuCYCsPm+jvs="
   },
   "plasma-systemmonitor": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-systemmonitor-6.0.4.tar.xz",
-    "hash": "sha256-rPWGChXXO3cn3cacJx/k3FbCcE2s86AuLHtUVon84kU="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-systemmonitor-6.0.5.tar.xz",
+    "hash": "sha256-ZiUY5tx2PRnL2HjBRaN2GmouJ2X9I3J4/90KKlJTCAs="
   },
   "plasma-thunderbolt": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-thunderbolt-6.0.4.tar.xz",
-    "hash": "sha256-WpcTdp20D5T9igq10I5eqhkHaN8W3+hIs5GjSDHYZh4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-thunderbolt-6.0.5.tar.xz",
+    "hash": "sha256-WZfeM874a3tsRK3Oai4dO7U2x9eqQ+HjUN0Ov3fLZlg="
   },
   "plasma-vault": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-vault-6.0.4.tar.xz",
-    "hash": "sha256-t5e1kynAJQn1i9D6l4zERP3tZ2o302yeT1xcbx7JDL4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-vault-6.0.5.tar.xz",
+    "hash": "sha256-L+PMc/e+9NTGR26gz9MuMl1bhx/fz/XBFB8gPd4L6U0="
   },
   "plasma-welcome": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-welcome-6.0.4.tar.xz",
-    "hash": "sha256-a8qHSddcujU+RYQuYofRki3NGM7UuK04aFhXC76cGFI="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-welcome-6.0.5.tar.xz",
+    "hash": "sha256-XChjJlDcoDD9mpNl28Vv4ImObUhjwkYlrW5QPBzCPsY="
   },
   "plasma-workspace": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-workspace-6.0.4.tar.xz",
-    "hash": "sha256-fywocclm5m1d4tY7yxpVT+ALTaa96T9pcAvRsfYNxWc="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-workspace-6.0.5.tar.xz",
+    "hash": "sha256-xU0tWt9esv7vcJK5IX8e1ZyY42n5tdexLddzZfTresk="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plasma-workspace-wallpapers-6.0.4.tar.xz",
-    "hash": "sha256-yLMIh5Nkdd5/DFzggG/gKt5VlM+Twc3pzbcvv7J2bxQ="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma-workspace-wallpapers-6.0.5.tar.xz",
+    "hash": "sha256-fqtNNHNe3/oSIrK1X9JEjX9iNeReAKG/mpRQ1za1O/A="
+  },
+  "plasma5support": {
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plasma5support-6.0.5.tar.xz",
+    "hash": "sha256-ioEefbocMK4mKJNMTakdLfpC3JMihul9rIlwZGKHuHo="
   },
   "plymouth-kcm": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/plymouth-kcm-6.0.4.tar.xz",
-    "hash": "sha256-UC67u4joCIxgnBy14Hd6EQ6GSyVTvB1qM6PEjdMVaN4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/plymouth-kcm-6.0.5.tar.xz",
+    "hash": "sha256-veWy0OMBjv2oB44yrqN0dTtOJRdxTJkUnl+Y0EbxJu8="
   },
   "polkit-kde-agent-1": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/polkit-kde-agent-1-6.0.4.tar.xz",
-    "hash": "sha256-4Py7ihz6uL5psnE7IQWwI1E3OB8f221GXDl45rhiayQ="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/polkit-kde-agent-1-6.0.5.tar.xz",
+    "hash": "sha256-cs+jZ/3UayyRduR80TB/LqccAgfy49zPBtKS3OTUSKk="
   },
   "powerdevil": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/powerdevil-6.0.4.tar.xz",
-    "hash": "sha256-F3O2IYGQmDHSTJFBo/3Y6WoJzwi9Q1qdmoYFlGsPJVk="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/powerdevil-6.0.5.tar.xz",
+    "hash": "sha256-J/mVvObyfjW3jgwjL43uj7pQ+5HXs6/RF1g723mhL9Q="
   },
   "print-manager": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/print-manager-6.0.4.tar.xz",
-    "hash": "sha256-QJJsrLZckMSd1HWPV7YGulcfSepm/0LAMcaf2+ciHAg="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/print-manager-6.0.5.tar.xz",
+    "hash": "sha256-V6wh/zTaLIxm9Hh43iwE0uoFOV8pd/yWxR3usEczozc="
   },
   "qqc2-breeze-style": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/qqc2-breeze-style-6.0.4.tar.xz",
-    "hash": "sha256-4dD5VqajzEqGHRs9Ie9JoeEYMGXINatTdo2fei/7kSw="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/qqc2-breeze-style-6.0.5.tar.xz",
+    "hash": "sha256-1PzFlkagZv05Kp7YZXGJ7sZ35yJJyKTnJH7YmrxHRJY="
   },
   "sddm-kcm": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/sddm-kcm-6.0.4.tar.xz",
-    "hash": "sha256-J5Wg1HqNdYZgAnS53GVuXo0fjWN+UCzEjMi8KNM9PTk="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/sddm-kcm-6.0.5.tar.xz",
+    "hash": "sha256-huWdNrSD+i70jYUDHG8Y8oaHvQ7otCOEsK4mwBSywCg="
   },
   "systemsettings": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/systemsettings-6.0.4.tar.xz",
-    "hash": "sha256-GMgBYjAIPY8uyY0zwBV3VgYMWhNuiZV2nb9+8ybEAu0="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/systemsettings-6.0.5.tar.xz",
+    "hash": "sha256-tyK6Ifq9jNJ+I3GoPjOppOFAMlfUVLPwHG+kbCh0z5M="
   },
   "wacomtablet": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/wacomtablet-6.0.4.tar.xz",
-    "hash": "sha256-hsxtxur7/UhEitBWggY1fVyoLb+cFHOz0VB8h3itlY4="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/wacomtablet-6.0.5.tar.xz",
+    "hash": "sha256-N8+dNHdReMoiPm2bM+iqwRmRO6ETFvS8Imkk4lOXDK8="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.0.4",
-    "url": "mirror://kde/stable/plasma/6.0.4/xdg-desktop-portal-kde-6.0.4.tar.xz",
-    "hash": "sha256-keVaeU8A/bdTBe0F9yoc4xDiKLEViG9yRxRzycfIiWA="
+    "version": "6.0.5",
+    "url": "mirror://kde/stable/plasma/6.0.5/xdg-desktop-portal-kde-6.0.5.tar.xz",
+    "hash": "sha256-AL30QtN7MICr/SlYQl3XJKOlAZ1Q39fLMZ5RYLJ6awU="
   }
 }
\ No newline at end of file
