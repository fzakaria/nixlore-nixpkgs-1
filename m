From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-session: remove unused argument
Date: Wed, 25 Sep 2024 17:29:02 +0000
Message-ID: <344481.patch.d5a0c1e5c779@nixpkgs.nixlore.dev>
In-Reply-To: <344481@nixpkgs.nixlore.dev>
References: <344481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344481/commits/d5a0c1e5c779ddf8df924c805d4d00e1875efbc1
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 81dea7e78e79..bab869482d2e 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -5,7 +5,6 @@
   rustPlatform,
   just,
   dbus,
-  rust,
   stdenv,
   xdg-desktop-portal-cosmic,
 }:
