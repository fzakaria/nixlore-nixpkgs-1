From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hareThirdParty.hare-json: 0-unstable-2023-03-13 -> 0-unstable-2024-04-19
Date: Sun, 07 Jul 2024 19:41:20 +0000
Message-ID: <325334.patch.eb252446b5cd@nixpkgs.nixlore.dev>
In-Reply-To: <325334@nixpkgs.nixlore.dev>
References: <325334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325334/commits/eb252446b5cd6a559bbe8fd70f9eb0e03162f36a
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-json/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-json/default.nix b/pkgs/development/hare-third-party/hare-json/default.nix
index d78b384cb94b..a96de33b914a 100644
--- a/pkgs/development/hare-third-party/hare-json/default.nix
+++ b/pkgs/development/hare-third-party/hare-json/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-json";
-  version = "0-unstable-2023-03-13";
+  version = "0-unstable-2024-04-19";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-json";
-    rev = "88256102a9fec62d494628e32cb406574e49e5e1";
-    hash = "sha256-Sx+RBiLhR3ftP89AwinVlBg0u0HX4GVP7TLmuofgC9s=";
+    rev = "b6aeae96199607a1f3b4d437d5c99f821bd6a6b6";
+    hash = "sha256-mgUzHGXbaJdWm7qUn7mWdDUQBgbEjh42O+Lo0ok80Wo=";
   };
 
   nativeBuildInputs = [ hareHook ];
