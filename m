From: "DOGael" <87737053+DOGamedev5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update Sha256 hash godot
Date: Sun, 10 Nov 2024 16:53:03 +0000
Message-ID: <355015.patch.86969bea90d4@nixpkgs.nixlore.dev>
In-Reply-To: <355015@nixpkgs.nixlore.dev>
References: <355015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355015/commits/86969bea90d43526e75a51c6057947e82e1e4d22
X-GitHub-Login: DOGamedev5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 164d5738c504..9ab4f4912176 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (self: {
     owner = "godotengine";
     repo = "godot";
     rev = "${self.version}-stable";
-    sha256 = "sha256-C+1J5N0ETL1qKust+2xP9uB4x9NwrMqIm8aFAivVYQw=";
+    sha256 = "sha256-Zzf5lKiJbWB0EYA2L5Oq3qpnmkucP+5qGZJ+Nmrnm94=";
   };
 
   nativeBuildInputs = [
