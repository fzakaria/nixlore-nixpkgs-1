From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Deleted trailing whitespace
Date: Sun, 25 Feb 2024 14:57:57 +0000
Message-ID: <291370.patch.8dee246a3656@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/8dee246a36562f646218daa0ca76ccd5dfa928c3
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liboprf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/liboprf/default.nix b/pkgs/development/libraries/liboprf/default.nix
index f32ca8768de1..607e413e2acf 100644
--- a/pkgs/development/libraries/liboprf/default.nix
+++ b/pkgs/development/libraries/liboprf/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "stef";
     repo = "${pname}";
     rev = "v${version}";
-    sha256 = "sha256-EHUz86JyKDdAJT+taqnjPfdqaGRNPHS7xqU6YA6jXS4="; 
+    sha256 = "sha256-EHUz86JyKDdAJT+taqnjPfdqaGRNPHS7xqU6YA6jXS4=";
   };
 
   nativeBuildInputs = [ libsodium makeWrapper ];
