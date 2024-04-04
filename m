From: "Matthieu Daniel-Thomas" <matthieu.daniel-thomas@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add powerpc64 arch
Date: Thu, 04 Apr 2024 11:32:31 +0000
Message-ID: <301520.patch.92183be291d3@nixpkgs.nixlore.dev>
In-Reply-To: <301520@nixpkgs.nixlore.dev>
References: <301520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301520/commits/92183be291d3ba2b183479ab8eca0acf3e30b3b7
X-GitHub-Login: Rider128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.21.nix | 1 +
 pkgs/development/compilers/go/1.22.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
index a03f87c2e7b7..b9694f7d4baa 100644
--- a/pkgs/development/compilers/go/1.21.nix
+++ b/pkgs/development/compilers/go/1.21.nix
@@ -32,6 +32,7 @@ let
     "mips" = "mips";
     "mips64el" = "mips64le";
     "mipsel" = "mipsle";
+    "powerpc64" = "ppc64";
     "powerpc64le" = "ppc64le";
     "riscv64" = "riscv64";
     "s390x" = "s390x";
diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
index ddab1d422b2c..84a72ac56225 100644
--- a/pkgs/development/compilers/go/1.22.nix
+++ b/pkgs/development/compilers/go/1.22.nix
@@ -32,6 +32,7 @@ let
     "mips" = "mips";
     "mips64el" = "mips64le";
     "mipsel" = "mipsle";
+    "powerpc64" = "ppc64";
     "powerpc64le" = "ppc64le";
     "riscv64" = "riscv64";
     "s390x" = "s390x";
