From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] clarify why using `nix-env --query` makes sense
Date: Wed, 05 Jun 2024 09:03:46 +0000
Message-ID: <317392.patch.86446f38aee6@nixpkgs.nixlore.dev>
In-Reply-To: <317392@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392/commits/86446f38aee62995bb99b0e20c2f451ec8becafe
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/index.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 62540b83dff1..778969850631 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -28,7 +28,7 @@ Each supported language or software ecosystem has its own package set named `<la
 
 - List all derivations on the command line with [`nix-env --query`](https://nixos.org/manual/nix/stable/command-ref/nix-env/query).
 
-  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken).
+  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
 
   :::{.example #example-list-haskellPackages}
 
