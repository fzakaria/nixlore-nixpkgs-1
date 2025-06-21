From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: expose vscodeVersion as a passthru attribute
Date: Sat, 21 Jun 2025 15:51:24 +0000
Message-ID: <418785.patch.c6fffdd76791@nixpkgs.nixlore.dev>
In-Reply-To: <418785@nixpkgs.nixlore.dev>
References: <418785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418785/commits/c6fffdd767913c04070dc794848a4ec0ea605d22
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index be51acc0b3ac..c13d92c70251 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation (
           longName
           tests
           updateScript
+          vscodeVersion
           ;
         fhs = fhs { };
         fhsWithPackages = f: fhs { additionalPkgs = f; };
