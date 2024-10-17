From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] outguess: enable strictDeps
Date: Thu, 17 Oct 2024 22:30:04 +0000
Message-ID: <349412.patch.5de639226708@nixpkgs.nixlore.dev>
In-Reply-To: <349412@nixpkgs.nixlore.dev>
References: <349412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349412/commits/5de6392267081edbbd2ec0c2f507dd451dceb3c9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outguess/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ou/outguess/package.nix b/pkgs/by-name/ou/outguess/package.nix
index d84dd6532a3d..f67980f1fc57 100644
--- a/pkgs/by-name/ou/outguess/package.nix
+++ b/pkgs/by-name/ou/outguess/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   configureFlags = [ "--with-generic-jconfig" ];
 
   meta = {
