From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.libusbsio: 2.1.12 -> 2.1.13
Date: Tue, 03 Dec 2024 02:47:51 +0000
Message-ID: <361303.patch.92d110561b29@nixpkgs.nixlore.dev>
In-Reply-To: <361303@nixpkgs.nixlore.dev>
References: <361303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361303/commits/92d110561b29131122be665248daba2bda5bf4e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libusbsio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
index 4ebd50e349ec..ab099c119279 100644
--- a/pkgs/development/python-modules/libusbsio/default.nix
+++ b/pkgs/development/python-modules/libusbsio/default.nix
@@ -8,13 +8,13 @@
 buildPythonPackage rec {
   pname = "libusbsio";
   format = "setuptools";
-  version = "2.1.12";
+  version = "2.1.13";
   # If the versions come back into sync switch back to inheriting from c lib
   # inherit (libusbsio) version;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RdUhwilBOwg19ay3Po3zsxqlBV9FTy3btJDbO4YEKS8=";
+    hash = "sha256-3xudSyqfXq3wsFdOgBeGK1nSY0NZjx9UhmTqbQGXWyU=";
   };
 
   # The source includes both the python module directly and also prebuilt binaries
