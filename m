From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mumps: update scotch include dir
Date: Mon, 26 Aug 2024 21:35:22 +0000
Message-ID: <337565.patch.981629a05b84@nixpkgs.nixlore.dev>
In-Reply-To: <337565@nixpkgs.nixlore.dev>
References: <337565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337565/commits/981629a05b844bbfc775ac141c692e95fd6a61f7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index a02d7901617e..17c005946f57 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ [
       "LSCOTCHDIR=${scotch}/lib"
-      "ISCOTCH=-I${scotch}/include"
+      "ISCOTCH=-I${scotch.dev}/include"
       "LMETISDIR=${metis}/lib"
       "IMETIS=-I${metis}/include"
       "allshared"
