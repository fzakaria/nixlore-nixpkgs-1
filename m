From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chafa: split into multiple outputs
Date: Tue, 31 Dec 2024 11:27:15 +0000
Message-ID: <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
In-Reply-To: <369630@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630/commits/d4cfe92add422e0e49099c32b1d0a5365790f5a7
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/chafa/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
index c00215903f8b..490d1a7049d9 100644
--- a/pkgs/tools/misc/chafa/default.nix
+++ b/pkgs/tools/misc/chafa/default.nix
@@ -30,6 +30,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-9RkN0yZnHf5cx6tsp3P6jsi0/xtplWxMm3hYCPjWj0M=";
   };
 
+  outputs = [
+    "bin"
+    "dev"
+    "man"
+    "out"
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
