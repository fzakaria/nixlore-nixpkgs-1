From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.humann-unwrapped: init
Date: Sun, 08 Sep 2024 15:38:19 +0000
Message-ID: <340539.patch.0b2a4d1e6117@nixpkgs.nixlore.dev>
In-Reply-To: <340539@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539/commits/0b2a4d1e6117117c467e480280a66a4507d25dda
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f6ab42db962..cad7f1bd9d95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5818,6 +5818,10 @@ self: super: with self; {
 
   humann = callPackage ../development/python-modules/humann { };
 
+  humann-unwrapped = callPackage ../development/python-modules/humann {
+    humann-db = null;
+  };
+
   human-readable = callPackage ../development/python-modules/human-readable { };
 
   humblewx = callPackage ../development/python-modules/humblewx { };
