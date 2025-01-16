From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghcHEAD: 9.13.20241031 -> 9.13.20250115
Date: Thu, 16 Jan 2025 15:03:04 +0000
Message-ID: <374323.patch.a4d49e64ba8c@nixpkgs.nixlore.dev>
In-Reply-To: <374323@nixpkgs.nixlore.dev>
References: <374323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374323/commits/a4d49e64ba8c299d2dd6e58984d60193847f2273
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 10554c4cb48a..dc7aee5a0a22 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.13.20241031";
-  rev = "0b11cdc022ce33d089db95b2b2e7c1f4bb326d37";
-  sha256 = "0kqnpcgv49ricbr950lffs8gx7jrcg6anzc0qvwy5pb518w0d37i";
+  version = "9.13.20250115";
+  rev = "f6493dbccc7bf95dcdf946b978e262f739e3e15a";
+  sha256 = "02cfsqz2szms2dnqycn4fqs066apfa3m5nsg4dfyhkfilqia0szk";
 }
