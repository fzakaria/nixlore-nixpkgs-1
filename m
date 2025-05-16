From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2025-05-02 -> 0.13.0-unstable-2025-05-14
Date: Fri, 16 May 2025 04:07:18 +0000
Message-ID: <407519.patch.1a390c8d2580@nixpkgs.nixlore.dev>
In-Reply-To: <407519@nixpkgs.nixlore.dev>
References: <407519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407519/commits/1a390c8d258046e47d3fd79672257619a6706a5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 34ec693f0fa5..ffaf4ee7a957 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2025-05-02";
+  version = "0.13.0-unstable-2025-05-14";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "1cc63980747b80516f8fc4f022eedf18ae739086";
-    sha256 = "sha256-0VKlbCdfVE8XxGoKZQd5Gab5Aq3oq4EHdtCh3tEkgwI=";
+    rev = "82f540bb731fe4ae4575d48aefb2f837491ba4e6";
+    sha256 = "sha256-eP6QQu1FHq08lkZIwaPamuIQg54bLBMDF0UBfQnKiRQ=";
   };
 
   sourceRoot = "${src.name}/klippy";
