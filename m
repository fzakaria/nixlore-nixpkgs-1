From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gotify-server: remove unused buildGoPackage
Date: Tue, 26 Dec 2023 09:02:33 +0000
Message-ID: <276877.patch.f4ad5cd16c6e@nixpkgs.nixlore.dev>
In-Reply-To: <276877@nixpkgs.nixlore.dev>
References: <276877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276877/commits/f4ad5cd16c6eff28e1e69ddd09b531641c30add8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
index 57004b66b03a..45311b60232e 100644
--- a/pkgs/servers/gotify/default.nix
+++ b/pkgs/servers/gotify/default.nix
@@ -1,5 +1,4 @@
 { lib
-, buildGoPackage
 , fetchFromGitHub
 , buildGoModule
 , sqlite
