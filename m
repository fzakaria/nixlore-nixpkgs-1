From: "Arne Keller" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: fix source hash
Date: Wed, 04 Dec 2024 10:05:59 +0000
Message-ID: <361718.patch.7a424fcd22ea@nixpkgs.nixlore.dev>
In-Reply-To: <361718@nixpkgs.nixlore.dev>
References: <361718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361718/commits/7a424fcd22ead05e3424694e67db955b9ec487fe
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream must have sneakily replaced the tagged version.
---
 pkgs/applications/audio/mixxx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index f788f62ad02d..33dddd20cfc4 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -63,7 +63,7 @@ mkDerivation rec {
     owner = "mixxxdj";
     repo = "mixxx";
     rev = version;
-    hash = "sha256-foY4K1rSth0GUjM1xpctI3fpavVjGoPMnRN2tT4Lsqg=";
+    hash = "sha256-YfpFRLosIIND+HnZN+76ZY0dQqEJaFkWZS84gZOCdfc=";
   };
 
   nativeBuildInputs = [ cmake pkg-config wrapGAppsHook3 ];
