From: "Faye Chun" <faye@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mimic: update maintainer noneucat to fx-chun
Date: Sat, 03 Feb 2024 02:32:21 +0000
Message-ID: <285942.patch.298129a74004@nixpkgs.nixlore.dev>
In-Reply-To: <285942@nixpkgs.nixlore.dev>
References: <285942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285942/commits/298129a74004f0dcd5097cf2b716321f098f8c07
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mimic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
index 2819e288ec11..6baa1b5c7cb0 100644
--- a/pkgs/applications/audio/mimic/default.nix
+++ b/pkgs/applications/audio/mimic/default.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     homepage = "https://mimic.mycroft.ai/";
     license = lib.licenses.free;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.noneucat ];
+    maintainers = [ lib.maintainers.fx-chun ];
   };
 }
