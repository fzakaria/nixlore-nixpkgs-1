From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] efl: annotate why we use mesa
Date: Wed, 22 Jan 2025 06:41:48 +0000
Message-ID: <375759.patch.9cca2e80d65a@nixpkgs.nixlore.dev>
In-Reply-To: <375759@nixpkgs.nixlore.dev>
References: <375759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375759/commits/9cca2e80d65aae2dacef0f0d3abb8fa523ce6b5c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 8b9d3ccdc692..94390278a683 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libsndfile
     libtiff
     lz4
-    mesa
+    mesa # actually uses eglmesaext
     openssl
     systemd
     udev
