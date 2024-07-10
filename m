From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-signal: 0.6.1 -> 0.6.2
Date: Wed, 10 Jul 2024 20:23:19 +0000
Message-ID: <326179.patch.3e67353091c1@nixpkgs.nixlore.dev>
In-Reply-To: <326179@nixpkgs.nixlore.dev>
References: <326179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326179/commits/3e67353091c1041a00ec379eb356c5e2555c3929
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-signal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
index ab80e8374ad3..5d2503facb3c 100644
--- a/pkgs/servers/mautrix-signal/default.nix
+++ b/pkgs/servers/mautrix-signal/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "mautrix-signal";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "signal";
     rev = "v${version}";
-    hash = "sha256-JybQhVej82aWcsGLKS/tCBUuy9rARSe4d+ivYEZ0ve4=";
+    hash = "sha256-NNylBOtD06hUk8Hf4JojsVS9GHvuqxTKY59m3TgqVsk=";
   };
 
   buildInputs = [
@@ -18,7 +18,7 @@ buildGoModule rec {
     libsignal-ffi
   ];
 
-  vendorHash = "sha256-LHq/CH53/Jzh49qXdoqXURqTVbSitczw3yH3KU2BMpc=";
+  vendorHash = "sha256-hlr83xuT+9+rj1uJb6iksAjSeVxcHQGm+KUjLbrFZ2Q=";
 
   doCheck = false;
 
