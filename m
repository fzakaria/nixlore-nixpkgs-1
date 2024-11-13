From: "xinyangli" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtklock: add updateScript
Date: Wed, 13 Nov 2024 12:29:54 +0000
Message-ID: <355658.patch.798ff423c494@nixpkgs.nixlore.dev>
In-Reply-To: <355658@nixpkgs.nixlore.dev>
References: <355658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355658/commits/798ff423c494c842d2ff973d9a6b13513e625b8c
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/gtklock/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
index 79e3870b81a4..c83a2f76f474 100644
--- a/pkgs/tools/wayland/gtklock/default.nix
+++ b/pkgs/tools/wayland/gtklock/default.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation rec {
     "PREFIX="
   ];
 
+  passthru.updateScript = { };
+
   meta = with lib; {
     description = "GTK-based lockscreen for Wayland";
     longDescription = ''
