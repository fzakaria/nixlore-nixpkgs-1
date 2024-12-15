From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bottles: follow upstream deps in propagatedBuildIn puts
Date: Sun, 15 Dec 2024 16:48:25 +0000
Message-ID: <365397.patch.1efb60481406@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397/commits/1efb60481406c20e857d8c66aab447932b7dfb5a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index bf5714391514..62b3b2af8ab5 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -89,7 +89,9 @@ python3Packages.buildPythonApplication rec {
       pathvalidate
       fvs
       orjson
+      pycairo
       pygobject3
+      charset-normalizer
       idna
       urllib3
       certifi
