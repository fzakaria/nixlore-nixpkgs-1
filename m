From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixfmt
Date: Tue, 25 Mar 2025 19:08:59 +0000
Message-ID: <393168.patch.c3f744eff511@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/c3f744eff511f05f7b2e814df0978f4c9f71a3e9
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index f8b3864a692f..acdfa3c768cf 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -292,11 +292,9 @@ in
   hypergiant =
     old:
     (
-      (addToBuildInputsWithPkgConfig (
-        [
-          pkgs.libepoxy
-        ]
-      ))
+      (addToBuildInputsWithPkgConfig ([
+        pkgs.libepoxy
+      ]))
       old
     )
     // {
