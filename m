From: "vieta" <tng@bode.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlivePackages: add homepage
Date: Fri, 24 May 2024 19:37:08 +0000
Message-ID: <314355.patch.d11ca0e2e66b@nixpkgs.nixlore.dev>
In-Reply-To: <314355@nixpkgs.nixlore.dev>
References: <314355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314355/commits/d11ca0e2e66b6cc91fcea6df3739a0da6a03721a
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index c5a55cf0f9c9..7ff5f2d82a1a 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -58,6 +58,7 @@ let
   # common metadata
   name = "${pname}-${version}${extraVersion}";
   meta = {
+    homepage = "https://ctan.org/pkg/${pname}";
     license = map (x: lib.licenses.${x}) license;
     # TeX Live packages should not be installed directly into the user profile
     outputsToInstall = [ ];
