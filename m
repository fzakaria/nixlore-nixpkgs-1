From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] watchman: whitespace/ formatting fix
Date: Sun, 22 Dec 2024 12:24:22 +0000
Message-ID: <367358.patch.e43a49e408f9@nixpkgs.nixlore.dev>
In-Reply-To: <367358@nixpkgs.nixlore.dev>
References: <367358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367358/commits/e43a49e408f99f565263342b46bc734cae368996
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index d1565ed50899..ce4604a649ce 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: Do this in `fmt` rather than downstream.
     remove-references-to -t ${folly.fmt.dev} $out/bin/*
   '';
-  
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
