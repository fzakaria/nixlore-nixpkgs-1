From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Gear 25.04.0 -> 25.04.1
Date: Thu, 08 May 2025 12:06:45 +0000
Message-ID: <405214.patch.0fe619ae11d0@nixpkgs.nixlore.dev>
In-Reply-To: <405214@nixpkgs.nixlore.dev>
References: <405214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405214/commits/0fe619ae11d037a39a9bfd220f23040cd265a9e8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/falkon/default.nix     |   10 -
 pkgs/kde/generated/sources/gear.json | 1500 +++++++++++++-------------
 2 files changed, 750 insertions(+), 760 deletions(-)

diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
index b41cbaa59a87..a4fad195a7b0 100644
--- a/pkgs/kde/gear/falkon/default.nix
+++ b/pkgs/kde/gear/falkon/default.nix
@@ -5,20 +5,10 @@
   qtwebengine,
   qttools,
   python3Packages,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "falkon";
 
-  # Fix crash on startup
-  # FIXME: remove in 25.04.1
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/network/falkon/-/commit/31ba9472369256804400a2db36b3dca3b4be2d73.patch";
-      hash = "sha256-jLJjL4Bp03aZfM/OPXZzgL56T0C/2hHSzNERpbTitzw=";
-    })
-  ];
-
   extraNativeBuildInputs = [
     qttools
     qtwebchannel
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index b32e398aa8dd..61c58d81b9b7 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1252 +1,1252 @@
 {
   "accessibility-inspector": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/accessibility-inspector-25.04.0.tar.xz",
-    "hash": "sha256-Osk2I4udjuRw2+DqhjoVZh7MNL3UOR7Jf08UzjDxG/U="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/accessibility-inspector-25.04.1.tar.xz",
+    "hash": "sha256-l66J7x3pofI4OH5aoEfnuItcidKDIdzkAG3aN9Vese4="
   },
   "akonadi": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-25.04.0.tar.xz",
-    "hash": "sha256-gDTf0vaU7Qf/idF7Qsz08WJthErTNqg9gfA/swVWZ54="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-25.04.1.tar.xz",
+    "hash": "sha256-6bseirGeJDtnTFHZuQcyCAhz2dNdYgHITwuCHmL4rA4="
   },
   "akonadi-calendar": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-calendar-25.04.0.tar.xz",
-    "hash": "sha256-6LEMa+/aqBV+dpdGjDvKN/hFrIdXYgj3sl28JRgjJW8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-calendar-25.04.1.tar.xz",
+    "hash": "sha256-gyMRzH0HsUmW3Vd5s5x5k/LuMEqojxIxd1xCKPcK5e0="
   },
   "akonadi-calendar-tools": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-calendar-tools-25.04.0.tar.xz",
-    "hash": "sha256-vTg5fNxqhNyRR/2NSz4LMIM4k/ERWsbOtsBpWYZkNow="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-calendar-tools-25.04.1.tar.xz",
+    "hash": "sha256-vTmAcDRRKZzpLy5xswAQdA+ihGzMaVG/IBeYxr398I4="
   },
   "akonadi-contacts": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-contacts-25.04.0.tar.xz",
-    "hash": "sha256-WfQXxE6EMI99BSe/WsIwVT5wbDNn+rf5TV9qJbBQ4Yg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-contacts-25.04.1.tar.xz",
+    "hash": "sha256-ODhuGwd/itiWt5CDwroMcFWJINhspt3EWpaoiJx3F9s="
   },
   "akonadi-import-wizard": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-import-wizard-25.04.0.tar.xz",
-    "hash": "sha256-6x90ZFAiKO7S1LmmgUhXGeZmsSFQluxCC4qS39wOvsY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-import-wizard-25.04.1.tar.xz",
+    "hash": "sha256-FGLChbfnyWtEbnP6KFWkYCiMI4h5K6BGa0Lp3ARR+gg="
   },
   "akonadi-mime": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-mime-25.04.0.tar.xz",
-    "hash": "sha256-mtTvleVpjXqTbgn4nYr5Ko8pPaszK+sK7wgFtzjAhtM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-mime-25.04.1.tar.xz",
+    "hash": "sha256-k04RZvBw2SYve/LuVbECszJMNJvphkNRIpc+S8pIj9I="
   },
   "akonadi-search": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadi-search-25.04.0.tar.xz",
-    "hash": "sha256-2BvcOEowI0OWSSIOpt23wzdQW/17HBdLeWUzMq9G/TQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadi-search-25.04.1.tar.xz",
+    "hash": "sha256-a8mAcgTyTnCRSknp5hCHadm2ClTdwRlZNjS4c4tZbkk="
   },
   "akonadiconsole": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akonadiconsole-25.04.0.tar.xz",
-    "hash": "sha256-Wl9ySX+Nh6al1+xVSqtDS+axvV6tAeBYW7AFSQLlC68="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akonadiconsole-25.04.1.tar.xz",
+    "hash": "sha256-DxGPjGo9KPCiqOB/q41Ycj+VX364YMuqsOaIymu5L/I="
   },
   "akregator": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/akregator-25.04.0.tar.xz",
-    "hash": "sha256-NN/iGr1eaW4JupqiMJ3gTm1u2HM/Alfpnvrvwvz2EaY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/akregator-25.04.1.tar.xz",
+    "hash": "sha256-/Dgp+jJpNis88umxe4wNRSo0JO+5ez/dXk6GmCvdBSw="
   },
   "alligator": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/alligator-25.04.0.tar.xz",
-    "hash": "sha256-//1Eo5in6zTUYdw8yTyVoO+p6wtXoXjzbiasQefCocs="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/alligator-25.04.1.tar.xz",
+    "hash": "sha256-h6aoG65uOmjlHnXmkM2uYLl73TfuO/XoKx5Dig2PA8s="
   },
   "analitza": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/analitza-25.04.0.tar.xz",
-    "hash": "sha256-ZzkO7FQ41pOQ8tG6WJYEy4p4F/hryTGswk8CmrLbPyw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/analitza-25.04.1.tar.xz",
+    "hash": "sha256-PgyN+AC2llXD1SiXCz+/5vr4JIth0GmsGo13VVOB73A="
   },
   "angelfish": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/angelfish-25.04.0.tar.xz",
-    "hash": "sha256-G81FOSBEoPocy88aS7qFnbD9F9qWInVy1Z17KwKX5CE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/angelfish-25.04.1.tar.xz",
+    "hash": "sha256-ppnnwg8H/m3FnzX/VD2Rq09/wS5aTN0tF3y+sBu5vck="
   },
   "arianna": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/arianna-25.04.0.tar.xz",
-    "hash": "sha256-zbpWRh8f1d3weUPgIWsSsQRR3Ycjp8CGZINf/i9K8bo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/arianna-25.04.1.tar.xz",
+    "hash": "sha256-STltBCDrulO03LG0546Ti+wJIR9TBmO+GKsMhkpSlRQ="
   },
   "ark": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ark-25.04.0.tar.xz",
-    "hash": "sha256-B6/KvAvPM7bdadbvSlUd+JpFAr5nfTtQeK27qA2I1bc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ark-25.04.1.tar.xz",
+    "hash": "sha256-6dImfLuNonhuhFbBJgesWqN4WJ6BEVnlC1xmffUUOn8="
   },
   "artikulate": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/artikulate-25.04.0.tar.xz",
-    "hash": "sha256-BlecrtsvUXFm1v6H6osPl8H26ZKJqvnF3+oBw4ZIdmg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/artikulate-25.04.1.tar.xz",
+    "hash": "sha256-Co+In+deR6dN9BD82yvIYGarxx8co7lKVya1EwzlY80="
   },
   "audex": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/audex-25.04.0.tar.xz",
-    "hash": "sha256-k+uS5fcuxlTLKyKS8OER/d6cPL3D+P/49Gab5FVo94c="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/audex-25.04.1.tar.xz",
+    "hash": "sha256-iB4SZ74dHNrgPQw+ehtxwl/junLD5FgttgSK7HRo6cg="
   },
   "audiocd-kio": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/audiocd-kio-25.04.0.tar.xz",
-    "hash": "sha256-cSdT7IOSJ2jkJXxQRADP21WBc767OcWUcNp1t3HB1rc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/audiocd-kio-25.04.1.tar.xz",
+    "hash": "sha256-eyLIGQea8M4M2QWFxKYBaRODKLZ3fnEN16Ncf75MrDw="
   },
   "audiotube": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/audiotube-25.04.0.tar.xz",
-    "hash": "sha256-4obKYQbwXMQE4WiSru959XBDRiQbEmqlljRZJjgt81g="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/audiotube-25.04.1.tar.xz",
+    "hash": "sha256-G9QmhqNyVmmm7UahiulCAIWINHEPDc7mIeoWQ0m4CBY="
   },
   "baloo-widgets": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/baloo-widgets-25.04.0.tar.xz",
-    "hash": "sha256-o9wY3dYFnIihE9oJpUcqk88I8R3Qw1jD07apgSfEXEU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/baloo-widgets-25.04.1.tar.xz",
+    "hash": "sha256-170d0vrFcIO4AQNrcLeOeu8xKpdszEvCJ+mKlz/wiZM="
   },
   "blinken": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/blinken-25.04.0.tar.xz",
-    "hash": "sha256-f54djMxJIOSZ1GMr6IunGT9Q2Nt0N5328LmjBWG0oOM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/blinken-25.04.1.tar.xz",
+    "hash": "sha256-fw4f9JiM6QYTHATQRh7aNjJw+lzpKb1g0epEXw5XDL8="
   },
   "bomber": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/bomber-25.04.0.tar.xz",
-    "hash": "sha256-HmOSKjIEIO3soitoaLSp/aVIMy9EF3TlUC6thqt5jOg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/bomber-25.04.1.tar.xz",
+    "hash": "sha256-2zlvlKhg5cM0y0aKvrundLK55H1/xx+5nj11z7GJSLQ="
   },
   "bovo": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/bovo-25.04.0.tar.xz",
-    "hash": "sha256-peUux/RaGKprjUF2Sq5aq7/JDpBAw1YYUkfDd0dLveU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/bovo-25.04.1.tar.xz",
+    "hash": "sha256-ldrSBRj9Emw2MiKvODCHHL6JHe/2SAW72IKYR7vZk3M="
   },
   "calendarsupport": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/calendarsupport-25.04.0.tar.xz",
-    "hash": "sha256-+XgMuYtG3DGxUSqMBm5gtlCdF0fCr+wBzMu+LeaTBQI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/calendarsupport-25.04.1.tar.xz",
+    "hash": "sha256-Wn4Le5yNcnf8GJnuFT9MXzrLZP98cm63QovHgA7JTK0="
   },
   "calindori": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/calindori-25.04.0.tar.xz",
-    "hash": "sha256-GHz7J6tVezyyk+g7nWUBWY5JLpvj0MyJ6USy7RIPLyQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/calindori-25.04.1.tar.xz",
+    "hash": "sha256-LRvFihqCRSY29PRrjTF4o9RIe1bNMAkL3dIleOcBmcY="
   },
   "calligra": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/calligra-25.04.0.tar.xz",
-    "hash": "sha256-W/d8bG3H6JGzucu4rxDDOGo9TLegoTv3VoAkwwA5yR8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/calligra-25.04.1.tar.xz",
+    "hash": "sha256-+B6DK5tWLTniF3tFVpYIvpTuA7rgYaXnwn6y3Asr0+g="
   },
   "cantor": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/cantor-25.04.0.tar.xz",
-    "hash": "sha256-mPlmYfIK1Mkfpf5kvA7L7wPYWWm2SFHGYNLTaWgsPwA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/cantor-25.04.1.tar.xz",
+    "hash": "sha256-jpa5BEsAqhH71gwvhII4oU3pR1AcZXJawwksT/rXqLY="
   },
   "cervisia": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/cervisia-25.04.0.tar.xz",
-    "hash": "sha256-H+KlDqEL6OohiqGrXWEtUZsQu7UbTcH/oGqtQbpFMgk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/cervisia-25.04.1.tar.xz",
+    "hash": "sha256-t2BYLgJSK/VJEKNj4PvN7LO4UVF/+o/fFNs4+wQm2oQ="
   },
   "colord-kde": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/colord-kde-25.04.0.tar.xz",
-    "hash": "sha256-rFbO6E6QM8RsKGcds8p79BvPOAAA9QJXjBZI58oJWFw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/colord-kde-25.04.1.tar.xz",
+    "hash": "sha256-5L7CRVhdGipFjixBZJA/qYGv5KX8kFzN+jVcSCnxpL0="
   },
   "dolphin": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/dolphin-25.04.0.tar.xz",
-    "hash": "sha256-iZfsBO8SryJkff72exXqjxME964HbHuP1TGEpVoBKhg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/dolphin-25.04.1.tar.xz",
+    "hash": "sha256-HaMHZ/YteO3JtVYwXJiqyJ4GMknkMnNdLdR40yLkWt0="
   },
   "dolphin-plugins": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/dolphin-plugins-25.04.0.tar.xz",
-    "hash": "sha256-/xq+kEtfBRftcLsXr6mHvYQWKXtEulmIEBnE/58vTZs="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/dolphin-plugins-25.04.1.tar.xz",
+    "hash": "sha256-JLY/9GW/4NozfNqupIuPBaj5WdEQ/2E8hWjApDfOUnc="
   },
   "dragon": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/dragon-25.04.0.tar.xz",
-    "hash": "sha256-0h9RHLswV3FJRKqytM2knIqm81NLTqcb7H55kE0Mkx4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/dragon-25.04.1.tar.xz",
+    "hash": "sha256-CMPGloWE6QwbOZnnNjoweiMYuExRyIaSBoR2vpN9CXY="
   },
   "elisa": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/elisa-25.04.0.tar.xz",
-    "hash": "sha256-lkmRkDcPeOB7OtIdlNkk0CHdF8S/WYsh0BvwKip0lq8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/elisa-25.04.1.tar.xz",
+    "hash": "sha256-KmrUVQuEttFGqB4+p4lrObak9r3OHr2QENcdaHSZJww="
   },
   "eventviews": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/eventviews-25.04.0.tar.xz",
-    "hash": "sha256-rskuFiW4wJJOp91bf1lE5fAMy3Ymk+H54GH8WLhOz5o="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/eventviews-25.04.1.tar.xz",
+    "hash": "sha256-E420Tr7/KVmPj6UmbM0yAO0a5oz8QOikNRBUxAAjIXU="
   },
   "falkon": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/falkon-25.04.0.tar.xz",
-    "hash": "sha256-qtAQ1mQifd/h/AhLtvs2au11I0DgDA833fo6oyNi6Ew="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/falkon-25.04.1.tar.xz",
+    "hash": "sha256-ry/7LPTGLRfd+3N+cd/aeoWBbS+s9cgrryNDb8073vA="
   },
   "ffmpegthumbs": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ffmpegthumbs-25.04.0.tar.xz",
-    "hash": "sha256-b+Q2NyjT1LUrXRLTmrEpWdY+CLZ7rTwcA01Y+7pU/XM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ffmpegthumbs-25.04.1.tar.xz",
+    "hash": "sha256-1f5u/wDqL2IEAtUY86fL0z0EcSzDwyC8uDv6wa8nMfg="
   },
   "filelight": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/filelight-25.04.0.tar.xz",
-    "hash": "sha256-/s9BI6B0GjcCaeP5i3I/bQq1CkFAtJh5EDhWw30qysk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/filelight-25.04.1.tar.xz",
+    "hash": "sha256-Fp2x/jVtHWWFDZA8U3iZrRNC4qc9GADSt/v7ox8ONEs="
   },
   "francis": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/francis-25.04.0.tar.xz",
-    "hash": "sha256-zFQm8q+iJofpPzvV6Lq7x/kTsIu8Ovlsfs5+NNgYFtY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/francis-25.04.1.tar.xz",
+    "hash": "sha256-zPZBwXGfTytwNl+ZYy5BBWsGgr8XzJ5pmBfZk5NiWcU="
   },
   "ghostwriter": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ghostwriter-25.04.0.tar.xz",
-    "hash": "sha256-hurVJ6oB1KMc6DsoJCQq8gXsG7hL0l2Z+FYRLU37pm8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ghostwriter-25.04.1.tar.xz",
+    "hash": "sha256-gU1FDMhKnrEVQN5Aik7C0ZGMoA0FyloXLVvQE0AxIBA="
   },
   "granatier": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/granatier-25.04.0.tar.xz",
-    "hash": "sha256-bxt7wH7dEBb7XvstqxFyXbJnZpVCeCnSu8BN/lAiEs0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/granatier-25.04.1.tar.xz",
+    "hash": "sha256-7O0/9hp3nMaCNAf0Wx1AhuFnr0CmqDPPq7NjwUNuI4w="
   },
   "grantlee-editor": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/grantlee-editor-25.04.0.tar.xz",
-    "hash": "sha256-k3bDLOHCV2Uz/rLdu+9SqDTXWAFGxZ/A1R+DRsBJsqc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/grantlee-editor-25.04.1.tar.xz",
+    "hash": "sha256-8DaigFRKjKia8haQ5CRVreUeZpBK5rnzfeUAPXkgGGg="
   },
   "grantleetheme": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/grantleetheme-25.04.0.tar.xz",
-    "hash": "sha256-mz8O/UYDlgOWINgLB3V6UMCgGfPZa7SGDa7XJMNbLXA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/grantleetheme-25.04.1.tar.xz",
+    "hash": "sha256-+mC3zFy0foV1/LjwkdLq0z11EVnU0hGOZdxxOhrLfVw="
   },
   "gwenview": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/gwenview-25.04.0.tar.xz",
-    "hash": "sha256-q2x1RgqVxe49zK7FR47Wr8nuCbShnwH443+hdT8pqzw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/gwenview-25.04.1.tar.xz",
+    "hash": "sha256-6g9V2A7s+891kCgzFN2duWpMDprLNKy5YbNjah7nkl8="
   },
   "incidenceeditor": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/incidenceeditor-25.04.0.tar.xz",
-    "hash": "sha256-FoXNgP+AYu0RRyFpwO+M91JPuyENlytlZn4rMDtq44E="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/incidenceeditor-25.04.1.tar.xz",
+    "hash": "sha256-dRUJgki+MgeSHGzFDKdCfUt4514t4xRB9Z1Liisodtw="
   },
   "isoimagewriter": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/isoimagewriter-25.04.0.tar.xz",
-    "hash": "sha256-vyypKnlLNARhxAEIpRp3afZ3Q+E7BuZsJbGyrHFOwJM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/isoimagewriter-25.04.1.tar.xz",
+    "hash": "sha256-NbaHJaZY9IaYMlbtn8wn6Kk+Rzauj2aITVCk+RX12GY="
   },
   "itinerary": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/itinerary-25.04.0.tar.xz",
-    "hash": "sha256-N3VcqvLlWoQfcpIsnOSTLhrTRrr8HpzKE20RH21nk+g="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/itinerary-25.04.1.tar.xz",
+    "hash": "sha256-DbidOVHAZQhnPikyx7o3FwG/NMlRA2ijBAsfW1+jNHY="
   },
   "juk": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/juk-25.04.0.tar.xz",
-    "hash": "sha256-N2IkFMdl99SERmBzJPcVEe/M6JJSJOh/cOntX+CfkVU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/juk-25.04.1.tar.xz",
+    "hash": "sha256-5NFUd6tQdAB/k6qHJpZrZxuCc4PaHRnarK+ZNUkM6t8="
   },
   "k3b": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/k3b-25.04.0.tar.xz",
-    "hash": "sha256-/yBy2M8BpApNG7xS3F1w7vyry1OPHvBr3MscUpF9LpM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/k3b-25.04.1.tar.xz",
+    "hash": "sha256-YVtom8luPYgKWGaKrqdXZv+BxguVg/Nbs2rd++6R0iI="
   },
   "kaccounts-integration": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kaccounts-integration-25.04.0.tar.xz",
-    "hash": "sha256-wyZGHTnJyMw2bEL0aj7jVO5+4d5Ci3qDXyIhpSUrYpk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kaccounts-integration-25.04.1.tar.xz",
+    "hash": "sha256-MU/zRqIk0ro/u9wTAkHwalxcN9lxmcUSocYv6tf7/pM="
   },
   "kaccounts-providers": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kaccounts-providers-25.04.0.tar.xz",
-    "hash": "sha256-P7VLieJDybDALepk6783wfrgmcbnhirPFExvUxAs9lY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kaccounts-providers-25.04.1.tar.xz",
+    "hash": "sha256-v0ALGu8T8jX/oldBtFpqJFLwY6rE3h/ZSo/+xV+6Hk0="
   },
   "kaddressbook": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kaddressbook-25.04.0.tar.xz",
-    "hash": "sha256-0Href/km0Hevf3l+rfBPUfWXxzpvQ2pwkHxYy9bqJhU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kaddressbook-25.04.1.tar.xz",
+    "hash": "sha256-OMR3wf9EjoIAAYQ5hNrpRsTZ9OUlLAvFyWt5Ai6ac0k="
   },
   "kajongg": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kajongg-25.04.0.tar.xz",
-    "hash": "sha256-59ebskJ+NZuglTXMZVl1L1JU6Dt2QtSxhMTY4/vfAF8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kajongg-25.04.1.tar.xz",
+    "hash": "sha256-qkjEIyIjZkheY0R/h/X3pcxurvjBHrjbB3CC/gMlEY0="
   },
   "kalarm": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kalarm-25.04.0.tar.xz",
-    "hash": "sha256-v1Z1Qj8IAjXCIwn0SOTfttShuqqMYMv6Yya1WFFuPpI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kalarm-25.04.1.tar.xz",
+    "hash": "sha256-I4lNVpr6i1NJlvS2OhoyXEImukhy8Eef4PjJnng2/e0="
   },
   "kalgebra": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kalgebra-25.04.0.tar.xz",
-    "hash": "sha256-mTvca8axbTrySod5QQ/EgY+SZgKUSUwlW2jmP0p8zcI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kalgebra-25.04.1.tar.xz",
+    "hash": "sha256-SmEeiZ4+vMEpI/EYcVBy+O4uUvV+mC/yI0K7e4ZQea8="
   },
   "kalk": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kalk-25.04.0.tar.xz",
-    "hash": "sha256-IrFqMvokYUHqaCrkBQf9Pp0L3tKJOxLIcv4uMooKqu8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kalk-25.04.1.tar.xz",
+    "hash": "sha256-UvGKqtHrjfcTMFee1mAtpHi3Z69+l4C8Q2xn2LtSjDk="
   },
   "kalm": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kalm-25.04.0.tar.xz",
-    "hash": "sha256-CL+WAa5Xlvo2Z9ScyumiW3U913wiPHFMZFImK9J8t9k="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kalm-25.04.1.tar.xz",
+    "hash": "sha256-mx40htAOStgXRDsE2DHx1/YW10p/sGmOWdX+uMINPLM="
   },
   "kalzium": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kalzium-25.04.0.tar.xz",
-    "hash": "sha256-dlco2xT4NIY/o4k/cNA00qdrBqpMhs5V8Vv9VEN/1fA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kalzium-25.04.1.tar.xz",
+    "hash": "sha256-MaMaRdwtfFWBBm1eZlTCA44sc7FRJjKBcOOf3zYaG2Q="
   },
   "kamera": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kamera-25.04.0.tar.xz",
-    "hash": "sha256-Qu9pyhUJBDZ4rsVT4U83EsdTQ5BX1Ti7qJQsNX2ciJA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kamera-25.04.1.tar.xz",
+    "hash": "sha256-v8NdzlrhRoRs+UDvs8WctDZgYNZqbeJioLTQ679OvhA="
   },
   "kamoso": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kamoso-25.04.0.tar.xz",
-    "hash": "sha256-cpIrsuTUKV2r25qLyWNfDdXQRkN8qOreDvksPKZwP+s="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kamoso-25.04.1.tar.xz",
+    "hash": "sha256-BOqCVgAq7MeaKx3eRsXOCOZZXJFEGj51PwhjDud0SQQ="
   },
   "kanagram": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kanagram-25.04.0.tar.xz",
-    "hash": "sha256-TNGs8qEvTZm0tGbMEqMky1Jfjyb2P67CzZhYWYHq8tw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kanagram-25.04.1.tar.xz",
+    "hash": "sha256-UKjO9Z8UY1YmGfttsRWsfvPjRCX4FYeCSR2i86aKP1k="
   },
   "kapman": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kapman-25.04.0.tar.xz",
-    "hash": "sha256-CAQHc8cQ5dkiyhrB1Xv6pASiI8mvjoAKNF2nljXTjsE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kapman-25.04.1.tar.xz",
+    "hash": "sha256-71wVm1BcybrUNHORlgpL36avaR2XfVETjLEi2BzLsME="
   },
   "kapptemplate": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kapptemplate-25.04.0.tar.xz",
-    "hash": "sha256-D/Hb+KMYkoOo+HgdloouqW2XNK045TEt7WAX+lUww8w="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kapptemplate-25.04.1.tar.xz",
+    "hash": "sha256-S855smMJeCVYHSGlEIbI8dgUU23W5BT325kEP5Nae74="
   },
   "kasts": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kasts-25.04.0.tar.xz",
-    "hash": "sha256-SeCYPPcNF+F3ElXAMh10YCxU4oz30U0xQyhtmiLImP4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kasts-25.04.1.tar.xz",
+    "hash": "sha256-o5D/TGnuYZ3uoAiFmb8vF4iEWGjtPfN9p8fNVW1LoYI="
   },
   "kate": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kate-25.04.0.tar.xz",
-    "hash": "sha256-9uDk2lakvwOR2INjvr4/hoHKA35uKeCVHDlifjKZJxI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kate-25.04.1.tar.xz",
+    "hash": "sha256-gg8EEqhIVHKETqg4gcR+G5AJPOPicp5pEPnTWT/lMKo="
   },
   "katomic": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/katomic-25.04.0.tar.xz",
-    "hash": "sha256-z+0oa/BhoC+3ac5Jc9og4nIYpXkWVw4f2LXT6IZFZjU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/katomic-25.04.1.tar.xz",
+    "hash": "sha256-3/LDgLpjOGNPjophi2flgsq3szdiy3iZ12fOETk3fMo="
   },
   "kbackup": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kbackup-25.04.0.tar.xz",
-    "hash": "sha256-WIffFKUgRtSeOAzJw//DtF9TDX1ntYfkUsoPPS+VY84="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kbackup-25.04.1.tar.xz",
+    "hash": "sha256-rAMqPULe4ltaR9PqAEioI5m0udDcFvb0gtXuTeBywzA="
   },
   "kblackbox": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kblackbox-25.04.0.tar.xz",
-    "hash": "sha256-nJYE11AcDWBCvbYY+zXt/b2PGQdud2wKiAyGoWNAQa4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kblackbox-25.04.1.tar.xz",
+    "hash": "sha256-KWsAA4tV4s6Jee8yfW5stkKcxumT2NAcvUOS2VchY+Y="
   },
   "kblocks": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kblocks-25.04.0.tar.xz",
-    "hash": "sha256-DKR2HWFqNjfri1NtL/WBs7NZzbe2KchfbM+kHqe+UVk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kblocks-25.04.1.tar.xz",
+    "hash": "sha256-xhpN6fsMNutdg+JFmWJPSOGBAY/OfT/RxbKSEKf4Dsk="
   },
   "kbounce": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kbounce-25.04.0.tar.xz",
-    "hash": "sha256-EkWBSdNgSNQ4esJ0o6gT0FHBRBXpt6xGTnYSEYnluc0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kbounce-25.04.1.tar.xz",
+    "hash": "sha256-gAYdfMj2V7MdiI+TACk/1GMGMhXtXZ/joguoX624omA="
   },
   "kbreakout": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kbreakout-25.04.0.tar.xz",
-    "hash": "sha256-IHHLed5Oxzefuw27/J/crqZB9Y/hVNFib+A4rs72CwM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kbreakout-25.04.1.tar.xz",
+    "hash": "sha256-4TQrYWsim9UREo35ZEDGzIzqx5rhvLliZwebtzyLBd0="
   },
   "kbruch": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kbruch-25.04.0.tar.xz",
-    "hash": "sha256-YIh0xrcW5CAh74wM4g/LdTZZHq8gKC/rV3qd0nndhqs="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kbruch-25.04.1.tar.xz",
+    "hash": "sha256-Fd66s9ZHLtCo5I34NiuyGZArniHdKgTkaDucrpYoinE="
   },
   "kcachegrind": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcachegrind-25.04.0.tar.xz",
-    "hash": "sha256-m1yKH5fo3Ymfho/sAjbivdVdPgBk8acRnZtUgfL1hnI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcachegrind-25.04.1.tar.xz",
+    "hash": "sha256-C3NJuE9ekKnZywWyZCsqecJ6Yp2suFupTle5Uovh+XU="
   },
   "kcalc": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcalc-25.04.0.tar.xz",
-    "hash": "sha256-o0ZOoYVi9ZniC5rDBMRlh1aHhgnjf5hFpJ9T5/NueR4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcalc-25.04.1.tar.xz",
+    "hash": "sha256-uI4xr2fNhqKq2DbOCKUjHEdl4KnyAOEkSyw0yE8kllw="
   },
   "kcalutils": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcalutils-25.04.0.tar.xz",
-    "hash": "sha256-9JDrcXBJoXB32+UnLdk3JR2GmncZhiMjAXrLOYINOb0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcalutils-25.04.1.tar.xz",
+    "hash": "sha256-CfDd1OHTOxMuCIaticwAWC15/XOlS5SjHDcKXHsGNKo="
   },
   "kcharselect": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcharselect-25.04.0.tar.xz",
-    "hash": "sha256-TeU80JkpHgRs9HmHhojNJomn5/nuJ1UNmwNwMyPKtKQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcharselect-25.04.1.tar.xz",
+    "hash": "sha256-G01n4ShvMTiPpJ8oCXvEXXc4jHcpbbNbw0rOKtDZyEo="
   },
   "kclock": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kclock-25.04.0.tar.xz",
-    "hash": "sha256-JIlTBbFXbYDLZTRzU+sKEq8of5jvzEZZjx6QzYcafM0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kclock-25.04.1.tar.xz",
+    "hash": "sha256-m5cvJIx/eBD+1pOzkR4YJcDipeJyKitZrrQ5DT0/1lY="
   },
   "kcolorchooser": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcolorchooser-25.04.0.tar.xz",
-    "hash": "sha256-C6WVrXen1HlwsjCL8yGVmJ8G4Gx+nBBcQ2grJdE0kTU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcolorchooser-25.04.1.tar.xz",
+    "hash": "sha256-vtOywWP4d11AvKVYr9C4wYR+KbqbpSm0Evkhfws3gM8="
   },
   "kcron": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kcron-25.04.0.tar.xz",
-    "hash": "sha256-VlxAmvF9p+I5ixx+DFABa9HMdPbCGIg3R1aTQy7cDJM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kcron-25.04.1.tar.xz",
+    "hash": "sha256-K+qIgZOtiYa5tx2+6HJoGlLVDceaB+Ez/mxMUpBmGTk="
   },
   "kde-dev-scripts": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-dev-scripts-25.04.0.tar.xz",
-    "hash": "sha256-pyZPucf5+ggWniPOb4l2UIMnwSsi8OWB8hu9Wr1IXZ0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kde-dev-scripts-25.04.1.tar.xz",
+    "hash": "sha256-Qs2fP2vzLZiCLNfA9pkn4va6Rtd9Pa5SBKiWd7fVUAU="
   },
   "kde-dev-utils": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-dev-utils-25.04.0.tar.xz",
-    "hash": "sha256-ZM8quFcNmrkE4blRQZDwuvm85dohMsrvDAVlzn2mSNA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kde-dev-utils-25.04.1.tar.xz",
+    "hash": "sha256-2qTJt/cMQ5wegyphqcjGg1MxSZXwyhrHLmis0gcGDTQ="
   },
   "kde-inotify-survey": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kde-inotify-survey-25.04.0.tar.xz",
-    "hash": "sha256-ub1Jpw90c+B/+p69gaZ0IZwKrG8LIeaAWquwHdwk3Pg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kde-inotify-survey-25.04.1.tar.xz",
+    "hash": "sha256-G8PjwGpq4WQGDtQPKzxXjkKkHWoJ80mVOo4MgY6QBBY="
   },
   "kdebugsettings": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdebugsettings-25.04.0.tar.xz",
-    "hash": "sha256-88OxI1bM5liCRRdd0gjFnM5Vxa0us0aMfcs+QopyDzg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdebugsettings-25.04.1.tar.xz",
+    "hash": "sha256-xj9EPWF/tvj0KnuO39TzxlpvY+PLlNS3AYN8fNHXFM4="
   },
   "kdeconnect-kde": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdeconnect-kde-25.04.0.tar.xz",
-    "hash": "sha256-FEpl7XQd03vsTjBwPJOfSbi+zbUQdb1XAtet7ekdXKg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdeconnect-kde-25.04.1.tar.xz",
+    "hash": "sha256-6shY6dt5UuBuh4GCMsePe854iW3S/Cz9e6kj0dkb6KU="
   },
   "kdeedu-data": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdeedu-data-25.04.0.tar.xz",
-    "hash": "sha256-adEYhhECnNCqpLVKurPRi35Br/TfPJPxDzhmVzx+pyk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdeedu-data-25.04.1.tar.xz",
+    "hash": "sha256-mlWZc93EqojK4jo2ZNKte5GBtD04aTwo6yHOeSrLvHk="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdegraphics-mobipocket-25.04.0.tar.xz",
-    "hash": "sha256-vM/Wnj2/B5ox4G0/9a6dsfxu8AUlFjrxYubMEG8OkHk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdegraphics-mobipocket-25.04.1.tar.xz",
+    "hash": "sha256-50K2ppCZrqJ4B8DIVuFhsr2YWeh0XLsJrFHLTf2Ne/k="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdegraphics-thumbnailers-25.04.0.tar.xz",
-    "hash": "sha256-8szI+tGeU3AZiQ88Fg6f1abwn5NWZbUxsrJ/YKMU2+c="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdegraphics-thumbnailers-25.04.1.tar.xz",
+    "hash": "sha256-a7x11dEJzvUWhiIE/IV4uoKBoBAYhJIPgywX5EZAMmw="
   },
   "kdenetwork-filesharing": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdenetwork-filesharing-25.04.0.tar.xz",
-    "hash": "sha256-j5Hr2zZnff64UijdHQ5RmJrOPpDbtqUaGrC4Do2GuZk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdenetwork-filesharing-25.04.1.tar.xz",
+    "hash": "sha256-Y1Cw1dcYIcU9Sz+wB+x+OGyTNmGkL8ZALR2XWlEyEk4="
   },
   "kdenlive": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdenlive-25.04.0.tar.xz",
-    "hash": "sha256-PwfiPl5YRBrNAridlpszlAmU2dGoqABrFeYetXWr1Rk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdenlive-25.04.1.tar.xz",
+    "hash": "sha256-ygESH95vUuQVtbhP8vTZ/2ieA3WbVovsAFEnElqx6Uc="
   },
   "kdepim-addons": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdepim-addons-25.04.0.tar.xz",
-    "hash": "sha256-odxwbLoeg2h7gEVUvDQdtninHYBUA2SuE9D2xC8HNuE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdepim-addons-25.04.1.tar.xz",
+    "hash": "sha256-3lv6DERjD3/Ltq3f+RruPPW9Z1q+NKi2zho55AS333I="
   },
   "kdepim-runtime": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdepim-runtime-25.04.0.tar.xz",
-    "hash": "sha256-kvh1mx8dPMXGaBtRp3B514rBAOHdkWXOZBZ11hmkKpI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdepim-runtime-25.04.1.tar.xz",
+    "hash": "sha256-lZxTNdAMjrBbF3QtobehQrjG+RiEGU8/m/wJ9X8jMe4="
   },
   "kdesdk-kio": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdesdk-kio-25.04.0.tar.xz",
-    "hash": "sha256-jCIDHIcKgrv0+63WtiLZKny8qhwZF+aXWlCp2RFbfx0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdesdk-kio-25.04.1.tar.xz",
+    "hash": "sha256-Ri/2zYtLW2LDwNbmmp8lUUNsX49m+OAxwaK9ByZErTw="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdesdk-thumbnailers-25.04.0.tar.xz",
-    "hash": "sha256-8W2iNz5wPIi1frMJT+H+vahdXVo9ei5f3lD9Z0dJ3ng="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdesdk-thumbnailers-25.04.1.tar.xz",
+    "hash": "sha256-SQX53k1YvamqFAakkUsPvH4WKbHFG+ibiBUsHDSN/LE="
   },
   "kdev-php": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdev-php-25.04.0.tar.xz",
-    "hash": "sha256-dZuUJJMnnOPv2PXaWC1fI9YZ6d12UKMpQQRAJY2gYyE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdev-php-25.04.1.tar.xz",
+    "hash": "sha256-F+/hb7bVBnfCWmIZw1VOhI0aaHjbHnGh5oyxbC97ckI="
   },
   "kdev-python": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdev-python-25.04.0.tar.xz",
-    "hash": "sha256-f2KDAmhvn1FgfTkmeWS2+Z3Wvrf2oluXzxNNwxbiwfY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdev-python-25.04.1.tar.xz",
+    "hash": "sha256-ORyrzlRy7QqfdCRUQ5SIZk+J2bUnxJ1gIinE8Nqce74="
   },
   "kdevelop": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdevelop-25.04.0.tar.xz",
-    "hash": "sha256-S+NV1tJCaluK6jX8X/wCLgs5TlWNIlojIVgbDVRSc20="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdevelop-25.04.1.tar.xz",
+    "hash": "sha256-HAHAxVyOhbcuFEBUHQeEUdQppJN9Q5wNTFH6nx0DbjY="
   },
   "kdf": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdf-25.04.0.tar.xz",
-    "hash": "sha256-XAxJ/i1ffKCfBacO3GdgGd0Zla23ILDy1RZsZ3oBJTA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdf-25.04.1.tar.xz",
+    "hash": "sha256-hTieoYAPR4ED8IEJgqejMYFtp68FVOiUEOe70q0CJq8="
   },
   "kdialog": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdialog-25.04.0.tar.xz",
-    "hash": "sha256-Vj2zg82cIMOHw0uSB1X1LhRoT4vKKh997s92weDg1jk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdialog-25.04.1.tar.xz",
+    "hash": "sha256-pBmEq/TeVVaAJfbEXE0KlIpjdCdXNpV7Yr6gmORJ9is="
   },
   "kdiamond": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kdiamond-25.04.0.tar.xz",
-    "hash": "sha256-BDKO7pUAsChcef8Q+1GHFLotmmstLpqZH1/XyVx7Tqg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kdiamond-25.04.1.tar.xz",
+    "hash": "sha256-g63WShnBkcUNuZkjtGOneaP8KVr0kRRKhtV2/J7rSQs="
   },
   "keditbookmarks": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/keditbookmarks-25.04.0.tar.xz",
-    "hash": "sha256-AHuiPlIakssc6VJpjbCuLFg6lNQo7Q/qSvSeYKSKM90="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/keditbookmarks-25.04.1.tar.xz",
+    "hash": "sha256-3Ry9KGzGXic7mzLMvx1YKJdrVxBqi+kLIkmMWvWYnmg="
   },
   "keysmith": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/keysmith-25.04.0.tar.xz",
-    "hash": "sha256-AgHx35avF6+lqfC6P9Ll9YG154nmNPKYdQcfBmFlby4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/keysmith-25.04.1.tar.xz",
+    "hash": "sha256-t1Ot5d8Xlc2H70VGGJlxBMZEtTYzKfEXuxJMudYGKIU="
   },
   "kfind": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kfind-25.04.0.tar.xz",
-    "hash": "sha256-1T48om8FCDIAHNpvmogDJx4eVJabDTHfqKkk0a9UvQU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kfind-25.04.1.tar.xz",
+    "hash": "sha256-rEMeDfFCzChze5qw0zrDfTLUtaPD/MDg9lD6ZUHJDyI="
   },
   "kfourinline": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kfourinline-25.04.0.tar.xz",
-    "hash": "sha256-FJ6ipgr1JKt3nJdmK+wNVG7gARYzmlf5IrbBtZVsjRU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kfourinline-25.04.1.tar.xz",
+    "hash": "sha256-rgf0HT3DKBLssVNiO3om6+u+sJYBwimGBeh5ChVsPtw="
   },
   "kgeography": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kgeography-25.04.0.tar.xz",
-    "hash": "sha256-qLuk5NH3wVQXwLJQKI+fvlyNqbSRm+WOM1Z63GSS0bA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kgeography-25.04.1.tar.xz",
+    "hash": "sha256-tyPdTAf6CPhluYQRuMxN+9kZhWzG9u9cI2H7hsOdjyA="
   },
   "kget": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kget-25.04.0.tar.xz",
-    "hash": "sha256-VgoFTZqt9POaWMbaowlPSzK7bzq+b/htG9Qhtb+vMMo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kget-25.04.1.tar.xz",
+    "hash": "sha256-lEO9eNBD3/rCBV7XXNk4KnsIA6vlBUMOtnBdFQuRNHE="
   },
   "kgoldrunner": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kgoldrunner-25.04.0.tar.xz",
-    "hash": "sha256-W87KVVbGyGAFEsqImzmdSlZwaDePXwsHza69l6ZIvx4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kgoldrunner-25.04.1.tar.xz",
+    "hash": "sha256-XZPYWM2FJvQenFB9Ox4lTEX4oxob8xikZt8YwwgCHoI="
   },
   "kgpg": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kgpg-25.04.0.tar.xz",
-    "hash": "sha256-GgVZTU6LzyrTkfSMRvJTZbGajptuLCvMHTqI/SlI6QY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kgpg-25.04.1.tar.xz",
+    "hash": "sha256-xKtlHZ2kEmbZlkGP9zJ4gi5dp001YKXXZiZt+qYfcyA="
   },
   "kgraphviewer": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kgraphviewer-25.04.0.tar.xz",
-    "hash": "sha256-Sf8nZdMUR9nLPWnuphcdeXWCPAHc8cdatboj6Qx7ngY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kgraphviewer-25.04.1.tar.xz",
+    "hash": "sha256-jzqZlrZ//66m5zWCZIg5s2atmS9uzyEqndi8c1RSlIU="
   },
   "khangman": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/khangman-25.04.0.tar.xz",
-    "hash": "sha256-7xtk1n+C2oBj2fM84wVB8eqvzE32RGBbd9dm7C6HarI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/khangman-25.04.1.tar.xz",
+    "hash": "sha256-xbxVbQ677INjWslNiKml35VImfBg5CzywoTMw2HDP/c="
   },
   "khealthcertificate": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/khealthcertificate-25.04.0.tar.xz",
-    "hash": "sha256-ANWJ1m7mbDZ2X8NsN+CyxRGYNgl9phIhyFm/20j+D3U="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/khealthcertificate-25.04.1.tar.xz",
+    "hash": "sha256-mkJcwe9bh/FfN5DHRceS0XebqFu92EDh+ltl0AU+L08="
   },
   "khelpcenter": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/khelpcenter-25.04.0.tar.xz",
-    "hash": "sha256-2Xo7I87cOStelcK1f1A1VvZ97WQ4KmJNzODaH5XDIg8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/khelpcenter-25.04.1.tar.xz",
+    "hash": "sha256-xAn2ApE3RycAxn+pnoFpoT9GY/3BXaobPQLY01gzQs0="
   },
   "kidentitymanagement": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kidentitymanagement-25.04.0.tar.xz",
-    "hash": "sha256-5r0CY1z0df3z3+pAvA9c4RCcw7wx1k4NWEQXdRBoiwk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kidentitymanagement-25.04.1.tar.xz",
+    "hash": "sha256-m8PVfaklSiH9//HPMmzhZ4odieN9x+TK1/6nMnpdxT4="
   },
   "kig": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kig-25.04.0.tar.xz",
-    "hash": "sha256-FTFeAzMYLz2VYTb/dhjvJ+wqWWxWrcJtFCai6Y2597M="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kig-25.04.1.tar.xz",
+    "hash": "sha256-gJN9pSrGm3pisMKp2gvxji6x2qEhLDmqBCJKMSDTQBA="
   },
   "kigo": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kigo-25.04.0.tar.xz",
-    "hash": "sha256-OHQneu01hrAbJYpsMX+0TCWVxeMKtSmhWHOqXH7WSb4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kigo-25.04.1.tar.xz",
+    "hash": "sha256-OQaeK3rXyr/89CHrdYGkQVP16uLyYf+OK/MkucAxWyo="
   },
   "killbots": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/killbots-25.04.0.tar.xz",
-    "hash": "sha256-6jEbyBR5880WCie6HfONbCSr10crizrKfYEYz4UdMsA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/killbots-25.04.1.tar.xz",
+    "hash": "sha256-wRgt3W+4LhUzBO15nNWHkLcevauGrk9nM7ypcEGpKz8="
   },
   "kimagemapeditor": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kimagemapeditor-25.04.0.tar.xz",
-    "hash": "sha256-2tCr2aLayLHGGbeu4xsqBNIhJYiXRZqdkyMcKssa5A0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kimagemapeditor-25.04.1.tar.xz",
+    "hash": "sha256-/nilNzUBuKur4FAqPUI0NaKIUCcSfPgPpvt88jxxSSk="
   },
   "kimap": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kimap-25.04.0.tar.xz",
-    "hash": "sha256-fKBbqIlmpXI/Z+SNERZ+3HERP2F55R7T8RJoByeRao8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kimap-25.04.1.tar.xz",
+    "hash": "sha256-ghlPdteCn4yFrd8LgbNlqdEfabiFLfuT7SzF499FIkE="
   },
   "kio-admin": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-admin-25.04.0.tar.xz",
-    "hash": "sha256-ncSlOHVI7MKE8q7zUEnBuABZWenYkk8KvAahiFHXmhY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kio-admin-25.04.1.tar.xz",
+    "hash": "sha256-2/RhgXTc6zsLpRpPMborc0oOdFN24yRWQKGeeDe+P8M="
   },
   "kio-extras": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-extras-25.04.0.tar.xz",
-    "hash": "sha256-fIfcEH7TdfXf7XT/r4aiWZDBMeU5pHibeLpwdRsv76w="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kio-extras-25.04.1.tar.xz",
+    "hash": "sha256-+Cd/v4qkclkmslLi3gNnZ3ZzyNtYWl73vSZ2DTxTRFg="
   },
   "kio-gdrive": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-gdrive-25.04.0.tar.xz",
-    "hash": "sha256-9mR/fm517sddD/jpTmpJvZcmVfF2Di+iRhzyBgYuCyc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kio-gdrive-25.04.1.tar.xz",
+    "hash": "sha256-0AiT68GJkzd3F97VSVgZIorQrg+Q8OH8pLaa91dmfFg="
   },
   "kio-zeroconf": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kio-zeroconf-25.04.0.tar.xz",
-    "hash": "sha256-6EVUOprXRpFtXC+bA5jM6Bmz+to21WEDAjnxIJKsD0M="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kio-zeroconf-25.04.1.tar.xz",
+    "hash": "sha256-UGznwnc8/COXIzWyIUwcmtw5F4ZGmgUNrw42hZFshCg="
   },
   "kirigami-gallery": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kirigami-gallery-25.04.0.tar.xz",
-    "hash": "sha256-06vD2xMsbkGqg+4o7fkuBm4koLASMYBBCkQo8v0hpVU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kirigami-gallery-25.04.1.tar.xz",
+    "hash": "sha256-u9rFtTrnPoK3nvl25cTzNvKtHoKq8AfidjWwRI4EtBM="
   },
   "kiriki": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kiriki-25.04.0.tar.xz",
-    "hash": "sha256-pr5Chj0zRBES576W7S6/lT4SzguEpbOwIFriyNezn64="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kiriki-25.04.1.tar.xz",
+    "hash": "sha256-Ip1urLyWQDM6Woa38BFrwzGI56ZxX1YzM7sX6p2sYn4="
   },
   "kiten": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kiten-25.04.0.tar.xz",
-    "hash": "sha256-ucefwSciHEQvIWfQDzQQMZKA54eyzCqqTC6TDXNRAHw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kiten-25.04.1.tar.xz",
+    "hash": "sha256-z8LUnIjRrl5r1UyVockhL/ekgWks2WRv69oqRwBmkmU="
   },
   "kitinerary": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kitinerary-25.04.0.tar.xz",
-    "hash": "sha256-jameNSR81CTb6u4DUZYVSQq58fCuWP0k97ReNYsjC74="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kitinerary-25.04.1.tar.xz",
+    "hash": "sha256-6U1HeZhhA1zAazo0Ivk3ZxgtgrbKhVGIm+6YQUcsmaA="
   },
   "kjournald": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kjournald-25.04.0.tar.xz",
-    "hash": "sha256-qqr9Y6LX/Y/WboqDfXGAlHnkpc4g1465rpYGqEU/R6c="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kjournald-25.04.1.tar.xz",
+    "hash": "sha256-/ld5IMrCupUEq5kjP3iywjNTy3q3oaOs7qNCeafByIY="
   },
   "kjumpingcube": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kjumpingcube-25.04.0.tar.xz",
-    "hash": "sha256-nm++p4iPGSJADIj2qFCLtACc7HjAK6NpFHXNcfpaGhU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kjumpingcube-25.04.1.tar.xz",
+    "hash": "sha256-Z5NV2mTgXIk1CCrfl6IVAhM8v+ZmsflGnsIEBzlkKB4="
   },
   "kldap": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kldap-25.04.0.tar.xz",
-    "hash": "sha256-5D251kfnQq1onYu/cSzM6nE9epLA2wACklHraj3SDz0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kldap-25.04.1.tar.xz",
+    "hash": "sha256-4jwK8DaEWP1dRpbzqPP5I4LsT29ONko94U0rvgF+r7A="
   },
   "kleopatra": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kleopatra-25.04.0.tar.xz",
-    "hash": "sha256-vp+N4tMnCqsZTVmFvJiHW01+E2+EaSwP02dHkP2B/ko="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kleopatra-25.04.1.tar.xz",
+    "hash": "sha256-YfLEc1UesBy64rMA4nS1YuwZAU7j90xO6E81ZFRGuJs="
   },
   "klettres": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/klettres-25.04.0.tar.xz",
-    "hash": "sha256-tQ+duBynqPWWYYal4NtjgRkMu8/GXVutE7x1Nt36nU0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/klettres-25.04.1.tar.xz",
+    "hash": "sha256-5eKxQAh7GabtqK1oiLcUIwzGt8bUQ0+eQzSZJ3RGHDY="
   },
   "klickety": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/klickety-25.04.0.tar.xz",
-    "hash": "sha256-pr+vOoPAKcbrkLs88OQPl9431D8/1DtOXOg+3pYeT2s="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/klickety-25.04.1.tar.xz",
+    "hash": "sha256-TCv/4tJltmAm42drq62o8gWQdgrRVJGH8Ln1o/zm6xY="
   },
   "klines": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/klines-25.04.0.tar.xz",
-    "hash": "sha256-k+u2rNnjt38nKXvyg85AbuGKrcaUiY1OkcL638FvDXc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/klines-25.04.1.tar.xz",
+    "hash": "sha256-o8XFaPjJLYXW3XMrWHhtvMDAv4UmmLWuR4Yl9MdcDWI="
   },
   "kmag": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmag-25.04.0.tar.xz",
-    "hash": "sha256-hTq6LZjsDEbSNPz3LHF7jkTlKhwAg3JMkQAvKQLqxRQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmag-25.04.1.tar.xz",
+    "hash": "sha256-N7ejjsF4pVHoJF1Vm26EI6g8Rxben0HwAAvukWJFamA="
   },
   "kmahjongg": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmahjongg-25.04.0.tar.xz",
-    "hash": "sha256-IgtNd41CR2Ui+iw1vxkKW6CXB3o2R2FIGEwsHROxnTM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmahjongg-25.04.1.tar.xz",
+    "hash": "sha256-VerdIJyQ3zrUCp4Zgsa18UHeogAtqTucx2RrSXKiHck="
   },
   "kmail": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmail-25.04.0.tar.xz",
-    "hash": "sha256-uVfkfYCoiRY0clchHMglBBdlOjQfJbVG+8rQhzlvWXU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmail-25.04.1.tar.xz",
+    "hash": "sha256-++e3D2X/1CpUoluJDsw8iL0FB8OY1Nk4/RMB0G1j13c="
   },
   "kmail-account-wizard": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmail-account-wizard-25.04.0.tar.xz",
-    "hash": "sha256-ecbfGEsdM2wOBvgQ3Gfi41A58bVM7nwWH9wp7Klea8Y="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmail-account-wizard-25.04.1.tar.xz",
+    "hash": "sha256-Cj7B9obQxnSCKIEbd60CxZ6Z8ViKefYdcHPIb/TnQec="
   },
   "kmailtransport": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmailtransport-25.04.0.tar.xz",
-    "hash": "sha256-oVkPvGCdEh7kK/FR/HJ/icKAKzMqhdHghh/otG1IOIM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmailtransport-25.04.1.tar.xz",
+    "hash": "sha256-80eu5Krfz+MPO/Fk7kCcmMp4BIU4fpF/R6DTyHxG4cw="
   },
   "kmbox": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmbox-25.04.0.tar.xz",
-    "hash": "sha256-pMx3aPHtcoM4k2UBqEyWwnPz2OWgR7KdNNqAvGCzFEU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmbox-25.04.1.tar.xz",
+    "hash": "sha256-c3QABoBnz5HzgxHb/HVKMlwaIsAqt86X+uso8G8D1co="
   },
   "kmime": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmime-25.04.0.tar.xz",
-    "hash": "sha256-eo5Bdu8owRfVWTa3A7tUHsbAQQxS3o5AGCrqiWXiG6Q="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmime-25.04.1.tar.xz",
+    "hash": "sha256-igOa3GygKnCUmKgagcvx0o0nUlrjfOcUfUNJsNN6UB0="
   },
   "kmines": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmines-25.04.0.tar.xz",
-    "hash": "sha256-WHanFIFUZ+o91m1LhfRfrEV3aJtVHNqCUCy8cj0whGM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmines-25.04.1.tar.xz",
+    "hash": "sha256-vLU5CieDYxyaIEbujUbiCO02Q3tBhsX71mEqNQX/FUY="
   },
   "kmix": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmix-25.04.0.tar.xz",
-    "hash": "sha256-3XKbd0M558WpUCiqVbYpNAepDqwfVtaAXLzuX0CQuf8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmix-25.04.1.tar.xz",
+    "hash": "sha256-so9EjfVX4bD/3yje2xiOZpeUAzFE7ep4nvBeg70wA5g="
   },
   "kmousetool": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmousetool-25.04.0.tar.xz",
-    "hash": "sha256-pJhx90gE9YKuFj/Ssb8fgjHAnVcc1O3ZTy8lEoJPjN8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmousetool-25.04.1.tar.xz",
+    "hash": "sha256-PcPxXEQFKJ9sFZ+1W3YslLVE4KB/+DAAab2C+gOg4bI="
   },
   "kmouth": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmouth-25.04.0.tar.xz",
-    "hash": "sha256-PEukX/Cs9GQFW23KjintZ13FjcjnVfxF/fJfKWht7fQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmouth-25.04.1.tar.xz",
+    "hash": "sha256-Ih/Is0e/r1P41aDFcOhUdGKEfzM8jO+d9Qyu6Zvs7yk="
   },
   "kmplot": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kmplot-25.04.0.tar.xz",
-    "hash": "sha256-WOp5dNxeVmuNn2lt3V0M6DS2mR4wTWUMFGfTg4mbf/s="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kmplot-25.04.1.tar.xz",
+    "hash": "sha256-MuMhC5z3z6mqM0AQKvfXF5e4Wh2g5cYLH31v7177fMk="
   },
   "knavalbattle": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/knavalbattle-25.04.0.tar.xz",
-    "hash": "sha256-IepNixZ372+k21wc2qOOAnadjS+IjbwqVbt8oYCtVTU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/knavalbattle-25.04.1.tar.xz",
+    "hash": "sha256-Ox98zW4o709kY6imlkoMZRBZkPY29k43mGd1UILBy4c="
   },
   "knetwalk": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/knetwalk-25.04.0.tar.xz",
-    "hash": "sha256-fVLLks9ux+Z/KLhkiFYuvSPbaVlneZWx2XzqdzozO7U="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/knetwalk-25.04.1.tar.xz",
+    "hash": "sha256-CPX0cUMaCr/AOBT8dXYxFLMYrkPaeNk8VbSmw+Sc1go="
   },
   "knights": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/knights-25.04.0.tar.xz",
-    "hash": "sha256-Hsi0FZsx9zkDyCZni+HD2ZydlSOcCHW5U5eutGNdOXs="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/knights-25.04.1.tar.xz",
+    "hash": "sha256-40PgImv23y2+3MCa0SE4knoxAcj4mPewClcUpENlZr4="
   },
   "koko": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/koko-25.04.0.tar.xz",
-    "hash": "sha256-mzaGQMWmgvb2jMhef47boTmjS5i3WXbpUqel+TdT2KM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/koko-25.04.1.tar.xz",
+    "hash": "sha256-Jmg3hvAnLRomybev9PjRw6qChEqno6mzEnf3n8YBrOo="
   },
   "kolf": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kolf-25.04.0.tar.xz",
-    "hash": "sha256-9Qxb/OO9KenxZZBukkpAAQmtX+jAbEouMVQiSdAOeF0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kolf-25.04.1.tar.xz",
+    "hash": "sha256-mxj/CbtnJIxGxyvsWZe38dSlzgeAvXq/E7E35rOzyEA="
   },
   "kollision": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kollision-25.04.0.tar.xz",
-    "hash": "sha256-qpptrm2+hK6FoMztv5/jbXv5oq6ClPsWSKFFLugvCEI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kollision-25.04.1.tar.xz",
+    "hash": "sha256-9wNG4Sc8veU6kQPbYD3i1kAjV3oDPdwdyCmaa78jsC8="
   },
   "kolourpaint": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kolourpaint-25.04.0.tar.xz",
-    "hash": "sha256-D0EsPW+baSergq/AJ6Xqf7xNpmfvBo1Ty6fFmTGssGY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kolourpaint-25.04.1.tar.xz",
+    "hash": "sha256-rFaRQh3MgWsoX6eqT6xjeML1YZw60SX1NonUXjlEVbU="
   },
   "kompare": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kompare-25.04.0.tar.xz",
-    "hash": "sha256-bO3gAj1+jKVWkMswLxMFBkm1fbuqXqVBAFmsDKz4Eh4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kompare-25.04.1.tar.xz",
+    "hash": "sha256-waZee0dHin6RPQz3UQN7gUBnx0/SNHibYQpzwy8Dhwo="
   },
   "kongress": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kongress-25.04.0.tar.xz",
-    "hash": "sha256-XDj4Vtm/gWOLdkErd3QKRxa2XyqHmPVs5Q5sA7XFVHA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kongress-25.04.1.tar.xz",
+    "hash": "sha256-AmnGxokJTnWom/NRxugaG4Yqaoenx+9sC52qOsqqM8w="
   },
   "konqueror": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/konqueror-25.04.0.tar.xz",
-    "hash": "sha256-y2LufTOlMdSER1VrD+qIo0YYuWnJT5XX8AnFxb2amkU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/konqueror-25.04.1.tar.xz",
+    "hash": "sha256-1awO+AqkDtcyID9gB+gm4YxMXcWNo+A8IVUZGDfLqjc="
   },
   "konquest": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/konquest-25.04.0.tar.xz",
-    "hash": "sha256-hqODiJ1vk6OG6dIgjp1lIdgKvbIrZcSRA7EZDMToRM8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/konquest-25.04.1.tar.xz",
+    "hash": "sha256-N0BQ2pFdU1Z45V1CVeLXkPR2FSZALfLJJ0Vz7lHRz2E="
   },
   "konsole": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/konsole-25.04.0.tar.xz",
-    "hash": "sha256-0ybbpXsXMx5QMO1rq96h0zh2vAEfnJ+qAp+WWuc6edE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/konsole-25.04.1.tar.xz",
+    "hash": "sha256-lh7foKNFD+BhcqMKe3LPgQlWqItWKEcgL+uHBgaOdF4="
   },
   "kontact": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kontact-25.04.0.tar.xz",
-    "hash": "sha256-PrXDvqyWeqQkYHj6uTxFu6brmrg4NJ2Kh7bWYCZUCek="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kontact-25.04.1.tar.xz",
+    "hash": "sha256-5uaecUTM1uyN0eacKGAdCiA5pSPhZ8mYXT20+BzuexM="
   },
   "kontactinterface": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kontactinterface-25.04.0.tar.xz",
-    "hash": "sha256-/83ycrd7qe9z3IKVBMYNmYAROu2byIMCVsjewQ41HFQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kontactinterface-25.04.1.tar.xz",
+    "hash": "sha256-bwvXoEDK8aCjRapszD9LgZ6Ym3l0nm5dSyTnnaqH4rk="
   },
   "kontrast": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kontrast-25.04.0.tar.xz",
-    "hash": "sha256-bQRIuugrVRBWtiiBus+fsX6bPjuY+gAr4MkDA+bWMgw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kontrast-25.04.1.tar.xz",
+    "hash": "sha256-vTWkzq7UqP9nPrfMBdkMcqG1Ig9BrQ+Iy9kZcbZy9W8="
   },
   "konversation": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/konversation-25.04.0.tar.xz",
-    "hash": "sha256-ktHfx8uvqeHJ46QmrE6A4o30oVfgjwdvBlTDzm6YlNQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/konversation-25.04.1.tar.xz",
+    "hash": "sha256-6l4R+WZA/WrkDwRdqkRJrrFiHvo6xPDNjY3awvkUYcI="
   },
   "kopeninghours": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kopeninghours-25.04.0.tar.xz",
-    "hash": "sha256-shG83S04speVewaUx0+vV/qJvGpaphDdJFgoaa+koxo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kopeninghours-25.04.1.tar.xz",
+    "hash": "sha256-IoY3p1oVZujgc+Dp7CG2fTDW8jVu2ohABJ0uk+EnhDM="
   },
   "korganizer": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/korganizer-25.04.0.tar.xz",
-    "hash": "sha256-9aPpo9hqTWWT097libswJ06GNPEG5PgeH2GVXRuBjmM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/korganizer-25.04.1.tar.xz",
+    "hash": "sha256-qc20b/6LdqhxLLaF+CKcv3gyJMstvQHhWU1nHY10QD0="
   },
   "kosmindoormap": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kosmindoormap-25.04.0.tar.xz",
-    "hash": "sha256-uFmU2vb3FikoF3SCXgmu4bAUgTqXQe2Ytwuv889Wq1A="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kosmindoormap-25.04.1.tar.xz",
+    "hash": "sha256-AuIa+WSSrIWkofUud7ZkAA2L5854ea8KIn6WYGpqc1I="
   },
   "kpat": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kpat-25.04.0.tar.xz",
-    "hash": "sha256-YvU8wlVK/58FHGN6R7roucX9rVc0xAptVwPaq2yjVmk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kpat-25.04.1.tar.xz",
+    "hash": "sha256-3GpA631pEtuWiHVIoE5xOdidHWJSgpAhaQqFskqE4Ks="
   },
   "kpimtextedit": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kpimtextedit-25.04.0.tar.xz",
-    "hash": "sha256-O6o3lIifDJu8hixdcCHqfExZUo+fse5MBTYRMleD6ck="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kpimtextedit-25.04.1.tar.xz",
+    "hash": "sha256-2+gGBCUiDhtiAuw54x+OyW5gb99m3LssOZeJR97qd74="
   },
   "kpkpass": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kpkpass-25.04.0.tar.xz",
-    "hash": "sha256-Ob3hgx9wBVXImsBiFFELnx5Y8vXlg27BEZawf/H2IWo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kpkpass-25.04.1.tar.xz",
+    "hash": "sha256-oZkAAlZwh25Vhtma9rfMn8GdMaddY+Qeti3vSMGjHoQ="
   },
   "kpmcore": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kpmcore-25.04.0.tar.xz",
-    "hash": "sha256-lGOa/RRpPv0/WPvuVmVUKyov7UDF77fOqGfsq0VmoRo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kpmcore-25.04.1.tar.xz",
+    "hash": "sha256-wCM1HE/Uv/po/Y1XgOcTi5XRR9xjDPoB8QiZAE7FFgY="
   },
   "kpublictransport": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kpublictransport-25.04.0.tar.xz",
-    "hash": "sha256-ITTlHclWvUPOZz6FfNYsFa2YOyymipyhpn3tLOLANfQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kpublictransport-25.04.1.tar.xz",
+    "hash": "sha256-BHhrp+hr1UoRvGTDGM1rn/uReH6miSwDMM58zAVwsqg="
   },
   "kqtquickcharts": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kqtquickcharts-25.04.0.tar.xz",
-    "hash": "sha256-F8G6JOn5lmkXHwr/8n48bkLHZaQWsP2+mr94YRyCND0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kqtquickcharts-25.04.1.tar.xz",
+    "hash": "sha256-RZirgX/19kzlkIw0ehEh+NLjn0ygHMX50cGG64G+uO0="
   },
   "krdc": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/krdc-25.04.0.tar.xz",
-    "hash": "sha256-yA0AjNQ3DNef+Yf+eS74oQ2l6ZSt24TohDQ6RtFLPfQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/krdc-25.04.1.tar.xz",
+    "hash": "sha256-vV4MgMrsrskqvtW5IZ3CORLiKjGvoPAY2fFpMIg0z7w="
   },
   "krecorder": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/krecorder-25.04.0.tar.xz",
-    "hash": "sha256-b590HRotmpX2y7607VaDuqphJdwADbD6Rc+YwMaXYEo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/krecorder-25.04.1.tar.xz",
+    "hash": "sha256-v+/2hfcGEOPKtwZ8NJwmRAQZbY5Lx9GGcv1f8FpkAlc="
   },
   "kreversi": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kreversi-25.04.0.tar.xz",
-    "hash": "sha256-Xt52n5EiSDwNy3o+zUv8DWVB/Yg31uZI73Ycl1zMkAU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kreversi-25.04.1.tar.xz",
+    "hash": "sha256-oZD/2FFMXg3pjk8iPE/LuE/e9ZLdmG9BArGxdL1K2TU="
   },
   "krfb": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/krfb-25.04.0.tar.xz",
-    "hash": "sha256-tP1Tad58fxNd1BowTLhlpf0yckg2Sc85xQghv4z+B1E="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/krfb-25.04.1.tar.xz",
+    "hash": "sha256-sHMJqEelDNzxSvolSh01dRPx9UQSg+wYYSXY3rzVF2w="
   },
   "kruler": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kruler-25.04.0.tar.xz",
-    "hash": "sha256-eeSqtYqS/8uxOBK+lr3jBrYUD8gfc4/AR1eRHFOLhEM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kruler-25.04.1.tar.xz",
+    "hash": "sha256-Ped6di9KcrJCy54y8+QsQVFHIs5iQAeeEtZ1ByEe7o8="
   },
   "ksanecore": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksanecore-25.04.0.tar.xz",
-    "hash": "sha256-4cYNbirPZpLKviH9cLRv0y2PWu72t2nC/691QB4MvKQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksanecore-25.04.1.tar.xz",
+    "hash": "sha256-EQM4IJAZ3DBxRofVwkM1V0YoTPrEEtz3A6wbbgf0i+U="
   },
   "kshisen": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kshisen-25.04.0.tar.xz",
-    "hash": "sha256-X4NfRCBNV4hwD8SVXkuHufvnKJymRm88nOKj/DEHPIs="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kshisen-25.04.1.tar.xz",
+    "hash": "sha256-WajYZHc8mLvUDa97mssaHVvJY7GpAqec8Cf0oU+6uMU="
   },
   "ksirk": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksirk-25.04.0.tar.xz",
-    "hash": "sha256-ax3HBpl/pqwlFntQpsSdu/+bj0C6LKDifEwF+D+0KVg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksirk-25.04.1.tar.xz",
+    "hash": "sha256-XoE41uXA3BXctmsCQVzIUbgjlX0gXL6ouFeaK/Lc3hk="
   },
   "ksmtp": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksmtp-25.04.0.tar.xz",
-    "hash": "sha256-KEEOz5qGu7eYh1hT0W5yJ0uoWWL3pUAW6NaqD9yrTw0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksmtp-25.04.1.tar.xz",
+    "hash": "sha256-QrptuEs1/2tQ7li6TaFOzNpEtgJCtAldU/RhKdbbxH0="
   },
   "ksnakeduel": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksnakeduel-25.04.0.tar.xz",
-    "hash": "sha256-IJe8cXmqLx7x+HD5VrcXO8efrgKEcOTNf4IcR7+B+Ww="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksnakeduel-25.04.1.tar.xz",
+    "hash": "sha256-IZoIezYXE2IT7jriFj6TcFTTgYJebkpmfYJDro6bGuM="
   },
   "kspaceduel": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kspaceduel-25.04.0.tar.xz",
-    "hash": "sha256-TFGx/fAJDAvHDSgZIlX5SeATvIeI3PNh+uQu75Q4HlI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kspaceduel-25.04.1.tar.xz",
+    "hash": "sha256-BTV31qDbrauKqdse2wuwfym3gxUrPg+WPcQLIuW2u/M="
   },
   "ksquares": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksquares-25.04.0.tar.xz",
-    "hash": "sha256-1gTCnWG0pgmfdTGHMBSsJbHoipApHQNjb7+OZMlgNlw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksquares-25.04.1.tar.xz",
+    "hash": "sha256-ZJuj7lBUUB/bJWe9Y6l1JJpLqUy709OnrbFmwILLq6w="
   },
   "ksudoku": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksudoku-25.04.0.tar.xz",
-    "hash": "sha256-E0pBWCGio/fJmkclGqmIVFCB2mvXyyNWw1DQVLQpDFY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksudoku-25.04.1.tar.xz",
+    "hash": "sha256-HIEnSfFM4/gb45nfa8L8FEI+4YlKInsaKNbCxb38BRM="
   },
   "ksystemlog": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ksystemlog-25.04.0.tar.xz",
-    "hash": "sha256-Cwg3IRSMzoDBNDezrB0vaDdZum3KYLyaZRYQwd9z63Y="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ksystemlog-25.04.1.tar.xz",
+    "hash": "sha256-tQoJcMcGD1MRYW0zyQDpabyaWnnKpt8zKQW3Kr133eQ="
   },
   "kteatime": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kteatime-25.04.0.tar.xz",
-    "hash": "sha256-qH2OYM284+9SdC2Aanu1EVvOYN+w5EOf3mp3g43Dkdk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kteatime-25.04.1.tar.xz",
+    "hash": "sha256-gQ2XGoaFF+c1JX2X1+PDLMyAQq1e/e1wqrAH38I0k5g="
   },
   "ktimer": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktimer-25.04.0.tar.xz",
-    "hash": "sha256-zbsHzOEFZJQ/pvEjr3gqbCqELJu5jEo/jB8Nrn5wzak="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktimer-25.04.1.tar.xz",
+    "hash": "sha256-VTBqhktjJ4c3u50Ic6m7A7GIPm7lDyTNohdeXwnUb7k="
   },
   "ktnef": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktnef-25.04.0.tar.xz",
-    "hash": "sha256-A33YMrOOn8ejliiWZPTqGY8ykJJ+mlfyYPnN57VkSBQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktnef-25.04.1.tar.xz",
+    "hash": "sha256-mBlv3bN43Nc4rmhZ1GE6yuhR2e054ESpQe6TneGoo9E="
   },
   "ktorrent": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktorrent-25.04.0.tar.xz",
-    "hash": "sha256-4CvGd7XY5yhe7P8F4sUR2W9svt4anQaXXhwnYzE5y1M="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktorrent-25.04.1.tar.xz",
+    "hash": "sha256-F82xW4qRfaKGwqIenW70IXq0IHPtGo3uJaugLMmqdIQ="
   },
   "ktouch": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktouch-25.04.0.tar.xz",
-    "hash": "sha256-YILL9CDAs1vLDfFCGtJgHUfJIrme42Ss7HHmfOHOR3U="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktouch-25.04.1.tar.xz",
+    "hash": "sha256-zqo7v/6DkK5TEulQpPT/a3oepJEoTZnGQeY/Mh7A1g8="
   },
   "ktrip": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktrip-25.04.0.tar.xz",
-    "hash": "sha256-5lX0C6R93ACJeZBSR9DiPAUJ0eEdhLFORcQYPAHY0K4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktrip-25.04.1.tar.xz",
+    "hash": "sha256-nlG4HrKDVNbAGFYT6WXN2C+GHd7bjsXQp1LNMCcLVGo="
   },
   "ktuberling": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/ktuberling-25.04.0.tar.xz",
-    "hash": "sha256-VFYUnVtfukvbArJqGR47UMWu0FjNYNzi/tLsEHcWtkE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/ktuberling-25.04.1.tar.xz",
+    "hash": "sha256-Ol0bnJRVxIqstUpbrvVk6OmctNWG7qAeW9Hfwb7fjLw="
   },
   "kturtle": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kturtle-25.04.0.tar.xz",
-    "hash": "sha256-oT7+PxKQfNEvExICM9nSWcOpvPMBV8UwallRMKwrqNM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kturtle-25.04.1.tar.xz",
+    "hash": "sha256-cSovcn2tB2IFi6WHsMCcIma5NKoUlhQjLIQbnCZ+rXw="
   },
   "kubrick": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kubrick-25.04.0.tar.xz",
-    "hash": "sha256-xfr+wfLubUmrOwgHRXXxYNyxBHpiDfmAceBENwfWvqk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kubrick-25.04.1.tar.xz",
+    "hash": "sha256-edzDXK6VsvLLEV05/ZP2wKM3Ys490x9R7ZWc+EIa2OM="
   },
   "kunifiedpush": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kunifiedpush-25.04.0.tar.xz",
-    "hash": "sha256-HFPGWXCrsPq0yppNINQXXwXwMLsYm3wIrfPRnJFd8EM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kunifiedpush-25.04.1.tar.xz",
+    "hash": "sha256-tMYPQwJziQI8YUsEMVc+1xAxfTWri3LTdmBr/Rmc5oE="
   },
   "kwalletmanager": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kwalletmanager-25.04.0.tar.xz",
-    "hash": "sha256-dMf0FKXfyuDar6A4B0ENj6AjV/XRHSKUEmoelZg+nWI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kwalletmanager-25.04.1.tar.xz",
+    "hash": "sha256-rPSftVm+CqLs6kq0lLZssqPacFnFoOoQe25pM/Ug1I4="
   },
   "kwave": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kwave-25.04.0.tar.xz",
-    "hash": "sha256-hko8uXPZYEa7qQnfRhKOenQppyy//Tfs1ZMPs93bWmM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kwave-25.04.1.tar.xz",
+    "hash": "sha256-HpB0+BQAanwYP+v1akBCOn6Og0Y1GUJ5zd4NC0e4kzM="
   },
   "kweather": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kweather-25.04.0.tar.xz",
-    "hash": "sha256-39+42ZGGsDEfQOrv94BWf0USGq4Occ+2dKStzQapAWI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kweather-25.04.1.tar.xz",
+    "hash": "sha256-fgIWxWJYQa36RzYxhsDkbZBpIsjF1W5fvjv0qKVZZWg="
   },
   "kweathercore": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kweathercore-25.04.0.tar.xz",
-    "hash": "sha256-F/II5KEmd48fvReVInksasod1hSgbOTNVFKl/m9nzUw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kweathercore-25.04.1.tar.xz",
+    "hash": "sha256-e/YXM/+nasZgtm9lsODArEYjDQd/A82TlY1ckamK/fY="
   },
   "kwordquiz": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/kwordquiz-25.04.0.tar.xz",
-    "hash": "sha256-DWo5R8TbZrVsakx9/sRtWm6Gtbz3J958M1YTiKbpGoA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/kwordquiz-25.04.1.tar.xz",
+    "hash": "sha256-LJzOFrqifc+C0m1cz9gy+/efo3aQY6e6PXEagCsjDGs="
   },
   "libgravatar": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libgravatar-25.04.0.tar.xz",
-    "hash": "sha256-YilJTmDvL62H61TUYdnTi0cI5v2HSfG2GSkR0SrYe/o="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libgravatar-25.04.1.tar.xz",
+    "hash": "sha256-hkzPaUzw9RvmctXgelJz60Au/JLF7UP6QHfbMp9kmpo="
   },
   "libkcddb": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkcddb-25.04.0.tar.xz",
-    "hash": "sha256-C+wME9BNEIIpYkURfFtT8NwKPGyjyDtxaOCvUyedpII="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkcddb-25.04.1.tar.xz",
+    "hash": "sha256-r0i60/lGFP7B8eN5Oi+ICO/667++FgPC1vJ0ja/4S+w="
   },
   "libkcompactdisc": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkcompactdisc-25.04.0.tar.xz",
-    "hash": "sha256-UOHqUv/W0O2DCtm//KevIT1BLbgcBIFLYzsdRO30AVA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkcompactdisc-25.04.1.tar.xz",
+    "hash": "sha256-BKqgo0sPwUNdefBL27nyZXQEJaBkmieBNb2jszX83lA="
   },
   "libkdcraw": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdcraw-25.04.0.tar.xz",
-    "hash": "sha256-8/OX++zGPwpu1ewsNHCwqHVJYzdrnHElo+n1K2do4y4="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkdcraw-25.04.1.tar.xz",
+    "hash": "sha256-bMX3QXeKfie2uasrDBfYFF89GXoiRS9gju12Fs1rJtY="
   },
   "libkdegames": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdegames-25.04.0.tar.xz",
-    "hash": "sha256-aaIbrnQbKOjHnC397jUqfOvJxmWKqlg4jVgbKnpABH8="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkdegames-25.04.1.tar.xz",
+    "hash": "sha256-QhrI4uZIpIrkpoCHNfzSeRbJqs5fDpn8giYGBF0HDL4="
   },
   "libkdepim": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkdepim-25.04.0.tar.xz",
-    "hash": "sha256-w2pQ+FIBpvU5PYluRyv1/plla4x2yujj+s+Hixd2a30="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkdepim-25.04.1.tar.xz",
+    "hash": "sha256-fpUS9be2WpRs+MG2PKPOoYKsn0TAxVffnU+gmD0U+kU="
   },
   "libkeduvocdocument": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkeduvocdocument-25.04.0.tar.xz",
-    "hash": "sha256-ZozELkfSGHkDP3+/Ez2+DXF9O3iQAZMF0GtLHrNVef0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkeduvocdocument-25.04.1.tar.xz",
+    "hash": "sha256-BhNYXD/WdcljLtAToUFUNtIeHDx3Y+tfYdrlTfCr59c="
   },
   "libkexiv2": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkexiv2-25.04.0.tar.xz",
-    "hash": "sha256-E4Gl3btCHFHF+fct+PM7qLZJw2J/qfMALB0NK2DJSHk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkexiv2-25.04.1.tar.xz",
+    "hash": "sha256-8GaVJ9H+fvIsPvfIJw7yner7CSPseCoi8c7Rt3U2cZA="
   },
   "libkgapi": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkgapi-25.04.0.tar.xz",
-    "hash": "sha256-VhEb2vle3MQ1JFRGT5ekG+2CRMdStmxyrE7AJmL3mgU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkgapi-25.04.1.tar.xz",
+    "hash": "sha256-suG0q1ZPZ80OLF+g+9OUkoEgvI0XoBmjbwcsUX9B7Lw="
   },
   "libkleo": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkleo-25.04.0.tar.xz",
-    "hash": "sha256-fOJHt6P1eIrFJIQbjIoyxTtO5JCTMQuR0p3F2AEMr9g="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkleo-25.04.1.tar.xz",
+    "hash": "sha256-BP5y9ANcUOAfN0HDtF8hcANTWKBJdMVJfJHNa+sw2AA="
   },
   "libkmahjongg": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkmahjongg-25.04.0.tar.xz",
-    "hash": "sha256-upzjo+pwlBfn+uAtQ79Ye0IRLgGqL7OD6OkBcPHfdUA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkmahjongg-25.04.1.tar.xz",
+    "hash": "sha256-+9SHHUKfLgm1ABfGd388xrzIMZEaQUXd7HQ4wqItws0="
   },
   "libkomparediff2": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libkomparediff2-25.04.0.tar.xz",
-    "hash": "sha256-QMZdcBTIMzAkeZs0TM8TpZUCMcWhB+5gCh9x6KncPBI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libkomparediff2-25.04.1.tar.xz",
+    "hash": "sha256-j30Mz3VTti/JM98Uh0d7gizttO0Hd6N0bRIlcgJJQnQ="
   },
   "libksane": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libksane-25.04.0.tar.xz",
-    "hash": "sha256-kaud1J1EdOvd+fR4rqrFX8hrbnjLdULyqQUEKRmL95o="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libksane-25.04.1.tar.xz",
+    "hash": "sha256-XDuDxzrH/XaAvpkzLaBuRn3mxtSc7sG3rjcrFmY3kCM="
   },
   "libksieve": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libksieve-25.04.0.tar.xz",
-    "hash": "sha256-c+jhV2K9vbIWAC2/UzJOcYZeo77MUkYHWfPrBulUTaA="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libksieve-25.04.1.tar.xz",
+    "hash": "sha256-ImnDZKqC3zudVmhbnaicpFAE76Vi0rP8RG7vDTCeUHo="
   },
   "libktorrent": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/libktorrent-25.04.0.tar.xz",
-    "hash": "sha256-8vJ/V9UqjIcwbNa4MZBHFjQFAr/Wj2+i9dWuYlDOtGQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/libktorrent-25.04.1.tar.xz",
+    "hash": "sha256-3jS5qe3kyyvLVfDYuzXFcfDneW4Sy0SGtQ/VUW2GPBQ="
   },
   "lokalize": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/lokalize-25.04.0.tar.xz",
-    "hash": "sha256-RN0r/vtT2KUILzIVoCpNvLFKwgFL8RF8rFrrx6rwlXo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/lokalize-25.04.1.tar.xz",
+    "hash": "sha256-1X1l7yoqIm4OA40tCquxkQts1dj0Ab4QfbNtFkVBfLA="
   },
   "lskat": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/lskat-25.04.0.tar.xz",
-    "hash": "sha256-St0LZ3nokqi2Lund/fJzQn2fq0pkjBdNP4Z1oLbrRRY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/lskat-25.04.1.tar.xz",
+    "hash": "sha256-YAO872KNpwGPygDIu4IPp4yI8VcDkCf+ivMJ9axWlwM="
   },
   "mailcommon": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/mailcommon-25.04.0.tar.xz",
-    "hash": "sha256-WuGGp4srSzIqT/5gmSgSSQ+fG8qgV3SqcgDQycoqXPI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/mailcommon-25.04.1.tar.xz",
+    "hash": "sha256-Z040Rf3seDx/0Onn5tMcRWp6GSi2EFdi2yMjy61lbdc="
   },
   "mailimporter": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/mailimporter-25.04.0.tar.xz",
-    "hash": "sha256-KGD7WJH+W9pKYLKdiZ618wzTbGpZhIv/jiFxzoCLSPk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/mailimporter-25.04.1.tar.xz",
+    "hash": "sha256-0lQSwQ3J3P+F4KViWYNsgROosUqtZoAea0eREO3PKV0="
   },
   "marble": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/marble-25.04.0.tar.xz",
-    "hash": "sha256-J73xdCFaZhNnle89CnovPgnSGxLSyD7DMJ2EOJ3VKQk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/marble-25.04.1.tar.xz",
+    "hash": "sha256-bSRpgnZE9yj5/JoCM4imaBP4GWh9Ff0sk5LYMj438OI="
   },
   "markdownpart": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/markdownpart-25.04.0.tar.xz",
-    "hash": "sha256-JhLPorzbmEMvdxeMThuPWWY3YqwpGylPqTT00qCzZLQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/markdownpart-25.04.1.tar.xz",
+    "hash": "sha256-X0KDGYQcqDuHHwDf/wEA3SPWn4zLyXZpVacRI0pdh4I="
   },
   "massif-visualizer": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/massif-visualizer-25.04.0.tar.xz",
-    "hash": "sha256-l6fSHoUFMT13/rRTu6rbrcei59jcANhlsYf7yMjCgdQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/massif-visualizer-25.04.1.tar.xz",
+    "hash": "sha256-0YW6vp/RVMndF4iUM4HJXWqAzI5jOQZlXyho+U69fag="
   },
   "mbox-importer": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/mbox-importer-25.04.0.tar.xz",
-    "hash": "sha256-2QnY60yIZh74iAldugFfPyYSHVfsJzYcEmzuhH1aMds="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/mbox-importer-25.04.1.tar.xz",
+    "hash": "sha256-79Ezy2qbFkopifa/ZCTKJO/ZeahI7TjQxCC9QqmStlk="
   },
   "merkuro": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/merkuro-25.04.0.tar.xz",
-    "hash": "sha256-ftM9f5Xb/zpslre4olIzPQpw9AQYVBM7qLITIHPeTF0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/merkuro-25.04.1.tar.xz",
+    "hash": "sha256-PQ8Rp1umQU747SPJmlIK+QY0c7mBu2UaENGHv7ZO0nA="
   },
   "messagelib": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/messagelib-25.04.0.tar.xz",
-    "hash": "sha256-+2R2KaQ2Kx/5kUMUy0ME7Jgjn+/aXPYhp+coJlpdkHw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/messagelib-25.04.1.tar.xz",
+    "hash": "sha256-kvDh/irBuMtTFo4YcJwgPUPMza44LQiVs+KEZ1ffB3A="
   },
   "mimetreeparser": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/mimetreeparser-25.04.0.tar.xz",
-    "hash": "sha256-dS/mCk5tIeM54NlgdEHzwiewI/TDSdhh8DmlfpqwUqU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/mimetreeparser-25.04.1.tar.xz",
+    "hash": "sha256-irjMoNSfysUM7+Sn8noDvujTHyR6JOBRfuI7aQWfJ34="
   },
   "minuet": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/minuet-25.04.0.tar.xz",
-    "hash": "sha256-d5UFWIQOyciQe7ILOYHA1PocspkEuvgRmUG9/FtKsXk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/minuet-25.04.1.tar.xz",
+    "hash": "sha256-Z30jSxjoJG+PvZ1l8CoMD8V3amTn1snMAIiwPmM53rc="
   },
   "neochat": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/neochat-25.04.0.tar.xz",
-    "hash": "sha256-j4LxTuz2tcuyBUqVfLiJ+8Al/jaMofyhq3ojGacxcgI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/neochat-25.04.1.tar.xz",
+    "hash": "sha256-5m2CkO4aUfgXoQzwg6GCMonp7OubzQoHR/CwV0JJV+o="
   },
   "okular": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/okular-25.04.0.tar.xz",
-    "hash": "sha256-T0GiKJ5ip3jF1ueW5YRol+AWHt0nOtmXmyBgu0jmG08="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/okular-25.04.1.tar.xz",
+    "hash": "sha256-+vPATwFPIHmKcTd3ZhNQkNGZtqiHfyWfjM7h74/8zHg="
   },
   "palapeli": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/palapeli-25.04.0.tar.xz",
-    "hash": "sha256-6WfJrwK67aKHknZW84Fd2cOiZkIXsJHqBn7p1kPHRqw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/palapeli-25.04.1.tar.xz",
+    "hash": "sha256-ZXNo0ljItHmsEEBYE/VBfhOX/S1yqImT5IVr09MD0CM="
   },
   "parley": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/parley-25.04.0.tar.xz",
-    "hash": "sha256-qRZ6xrxN80TdZCqlGuzsnFQeDKIPOKY8VIIIvVGXRkc="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/parley-25.04.1.tar.xz",
+    "hash": "sha256-hxceJqBKNiwBKDuWnu9AjU0RaLuC51goiX7BntFF5OA="
   },
   "partitionmanager": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/partitionmanager-25.04.0.tar.xz",
-    "hash": "sha256-TdeFsuUcxrOUS05Euxt9sgH+8kP2RjrDVU6DXlX4o1k="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/partitionmanager-25.04.1.tar.xz",
+    "hash": "sha256-fhPkCJViasOUikaFtsiYTIZa8f15TrzGSKpZnYeRwmE="
   },
   "picmi": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/picmi-25.04.0.tar.xz",
-    "hash": "sha256-bzUJIdQPnfc7TwHTl7X87CER6csHpfOa2e2LGHMgSOg="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/picmi-25.04.1.tar.xz",
+    "hash": "sha256-TKP65bZ+MwGnDM8nbOelazcnN8LJssGdd7fCP/7qcd8="
   },
   "pim-data-exporter": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/pim-data-exporter-25.04.0.tar.xz",
-    "hash": "sha256-gyXwkuc8nZ+kDrIBiUyUzzLZytat86BEQL6ZTDSMGPI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/pim-data-exporter-25.04.1.tar.xz",
+    "hash": "sha256-D6H+OBSe2ZdawtLxhczTURGOSdSmfK/Ivg79HZp0g3A="
   },
   "pim-sieve-editor": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/pim-sieve-editor-25.04.0.tar.xz",
-    "hash": "sha256-ZT1tmNDbGbGD71fDOYUevLy9LpBta3/JxwRBbpER0JU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/pim-sieve-editor-25.04.1.tar.xz",
+    "hash": "sha256-V6Hnfva5WIweItkMo/EkgL97HNVyUaQdBtY3q1wpm2Y="
   },
   "pimcommon": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/pimcommon-25.04.0.tar.xz",
-    "hash": "sha256-PXMJxxpr8jojiy9sX/T2uOdcge7uBWpPEtIr6zdP91A="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/pimcommon-25.04.1.tar.xz",
+    "hash": "sha256-U2pcBsFShV/FxJeR/FNSpa/TxFupXBXSjCNYmM+8ypc="
   },
   "plasmatube": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/plasmatube-25.04.0.tar.xz",
-    "hash": "sha256-56+uXsNVClbvkoDjRtiNfHwzLSYq3sCCunjyCslA6JU="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/plasmatube-25.04.1.tar.xz",
+    "hash": "sha256-LDS5bYQVkUEEg/7WpjLbYotFwEQxPp/99xBbCYY4emI="
   },
   "poxml": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/poxml-25.04.0.tar.xz",
-    "hash": "sha256-BOZNQpm42PKfzN69Lp5JNTzQbtBfcSGdv04UM2W77Ww="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/poxml-25.04.1.tar.xz",
+    "hash": "sha256-kTthg6l1wOxn8p1/zE9qQx4r+dS94JaNjDSEeDfK5oM="
   },
   "qmlkonsole": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/qmlkonsole-25.04.0.tar.xz",
-    "hash": "sha256-08cMTq1ZYMxww3Ja4+PS8mLHQtEHY7m7H9LTx9FtQnQ="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/qmlkonsole-25.04.1.tar.xz",
+    "hash": "sha256-cz3XzHuP6kYM109q025PnkesiSA/K49UbmXO6YQT2oI="
   },
   "qrca": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/qrca-25.04.0.tar.xz",
-    "hash": "sha256-/daSoqy5sFqbgOrs5MNTpMLIQkA3++nHslqHjG88Vuk="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/qrca-25.04.1.tar.xz",
+    "hash": "sha256-OySTPF6I1NveQsX3bcaBoFjIJMSyLwQV8b5aV+WCpH4="
   },
   "rocs": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/rocs-25.04.0.tar.xz",
-    "hash": "sha256-SS1py+u77n3QBzF0A9SITm2Xhh6bKDrxARD5zNkdVyE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/rocs-25.04.1.tar.xz",
+    "hash": "sha256-1xv9v9t/tJE0PTAxRP0T3uRdqwVs4leZYR52qtNIccM="
   },
   "signon-kwallet-extension": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/signon-kwallet-extension-25.04.0.tar.xz",
-    "hash": "sha256-N0Qc6cM3QKwiuTM424dpgX5Of0kl6tU6pZXyScYf07c="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/signon-kwallet-extension-25.04.1.tar.xz",
+    "hash": "sha256-94/Il8ISzg8JnTL8vkpdd81DYHB67iX2hhhhrv11b7o="
   },
   "skanlite": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/skanlite-25.04.0.tar.xz",
-    "hash": "sha256-wpc+VLfQTfr8C2lqIJO5zCRx0c5hXRgj69mJHkeKEuo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/skanlite-25.04.1.tar.xz",
+    "hash": "sha256-rkFuyQRCoHo0j8uZYDAuCCiSY7nbhzLDyMAbDQ+MNqo="
   },
   "skanpage": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/skanpage-25.04.0.tar.xz",
-    "hash": "sha256-xH+ciRexAc/hbsqTGmguG3Bp0Ec2pvKj0ZG3eckJXCM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/skanpage-25.04.1.tar.xz",
+    "hash": "sha256-BsEamDTL7kV6MWTmJ3oNuj0xbbeBBmLENaqdpQAIiTM="
   },
   "skladnik": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/skladnik-25.04.0.tar.xz",
-    "hash": "sha256-H3Cdet2BFKgu8GSsL4vtJ5c0IPTkfzhVwYBsWp4ePiE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/skladnik-25.04.1.tar.xz",
+    "hash": "sha256-KGVjnCXZ21HDvvABjkVzuMJWgZ8GUEMUwmR/w2KFRq0="
   },
   "step": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/step-25.04.0.tar.xz",
-    "hash": "sha256-gRrPD0S7vf2VZf7vknZvunynLPFZnQmsO6DPXfXHzeE="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/step-25.04.1.tar.xz",
+    "hash": "sha256-v8E2rClrYTgS0MLml5WDssKFarwF7GBc+CrStPtPGR0="
   },
   "svgpart": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/svgpart-25.04.0.tar.xz",
-    "hash": "sha256-U59yVyBZnKZ9UH88TgdSSsgZIyXxc7NEn4MJi9SqplI="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/svgpart-25.04.1.tar.xz",
+    "hash": "sha256-owkDx1j8GBgzTeTNb31ypP6aKEIybhh9RC7g55rhyvg="
   },
   "sweeper": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/sweeper-25.04.0.tar.xz",
-    "hash": "sha256-cLj9AYQw4CXyFBYcBXhdJmXNpISZ47q0d6Jc283n8Gw="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/sweeper-25.04.1.tar.xz",
+    "hash": "sha256-jGPkE8Oeqzv2Z4Rw+GDQ28bffu12WkJhYLPuRDnG1mQ="
   },
   "telly-skout": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/telly-skout-25.04.0.tar.xz",
-    "hash": "sha256-LFJFnQHzANp/CBsYICk2pBRdy5iI2lMdI+A6GNSc6l0="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/telly-skout-25.04.1.tar.xz",
+    "hash": "sha256-Ip5rEPTVu2ibP60nau4zJWuWgG098AX2lpUt0bUDmkM="
   },
   "tokodon": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/tokodon-25.04.0.tar.xz",
-    "hash": "sha256-V40kEhiZTKSFSjhkE+nsenwCKhg+b+02VUow+2aqeLo="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/tokodon-25.04.1.tar.xz",
+    "hash": "sha256-N6hLVd6AhZ6ZAq4m/vt0ht0c1mAPW8w8s+yc5shp9+M="
   },
   "umbrello": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/umbrello-25.04.0.tar.xz",
-    "hash": "sha256-Q7xw6RdhBMxQ71hBE0sgBjmrN9sPxGnwbE4c/bDWSsY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/umbrello-25.04.1.tar.xz",
+    "hash": "sha256-XaX2PbyLVrKcxPfL7tkagKIyFWJ2E/TbtRuiO2icAqU="
   },
   "yakuake": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/yakuake-25.04.0.tar.xz",
-    "hash": "sha256-XqGBrycR82VratvHWuoasLAE8Lj9l0yK1mROHfnX6uM="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/yakuake-25.04.1.tar.xz",
+    "hash": "sha256-8katM/RnsIc5Ox++Qx99o0dJ1nq7TAAv8jszOFXAid0="
   },
   "zanshin": {
-    "version": "25.04.0",
-    "url": "mirror://kde/stable/release-service/25.04.0/src/zanshin-25.04.0.tar.xz",
-    "hash": "sha256-vH0Utc5Kb3C7ThQUFQ3tDUwvuZTnfybd8IIaCl1N6fY="
+    "version": "25.04.1",
+    "url": "mirror://kde/stable/release-service/25.04.1/src/zanshin-25.04.1.tar.xz",
+    "hash": "sha256-fxs+Z2tEWAUktL5z6+EENRTZQSyNV0JhNlB97Lnh4Bg="
   }
 }
\ No newline at end of file
