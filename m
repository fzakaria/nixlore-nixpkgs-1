From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] miniz: set `strictDeps`
Date: Sun, 28 Apr 2024 02:22:54 +0000
Message-ID: <307371.patch.768e3b133718@nixpkgs.nixlore.dev>
In-Reply-To: <307371@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371/commits/768e3b133718ddf5c1fd24f8cc4a7a5c1fe901c0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/miniz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
index 24bf493ce2ea..0c4d902f40bb 100644
--- a/pkgs/development/libraries/miniz/default.nix
+++ b/pkgs/development/libraries/miniz/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
   passthru.updateScript = nix-update-script {};
 
+  strictDeps = true;
   nativeBuildInputs = [ cmake validatePkgConfig ];
 
   postFixup = ''
