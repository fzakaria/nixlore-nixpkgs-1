From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanblueprint: add to all-packages.nix
Date: Sun, 28 Jul 2024 20:38:29 +0000
Message-ID: <330728.patch.e405c212cbf3@nixpkgs.nixlore.dev>
In-Reply-To: <330728@nixpkgs.nixlore.dev>
References: <330728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330728/commits/e405c212cbf32805d5aedc3339bfd8cdef06a506
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b42940590f6e..f64feaeea4f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9965,6 +9965,8 @@ with pkgs;
 
   l3afpad = callPackage ../applications/editors/l3afpad { };
 
+  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
+
   leanify = callPackage ../tools/misc/leanify { };
 
   leatherman = callPackage ../development/libraries/leatherman { };
