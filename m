From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heroic: add icu to FHS env
Date: Sun, 25 Aug 2024 18:47:19 +0000
Message-ID: <337312.patch.2437b36cdac8@nixpkgs.nixlore.dev>
In-Reply-To: <337312@nixpkgs.nixlore.dev>
References: <337312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337312/commits/2437b36cdac87e85a1a4e20b04325c8d32ccd11b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #327153

(cherry picked from commit 2a5496d806d413bc02b9662717ac16e6dc0a2b62)
---
 pkgs/games/heroic/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index 24f7c96bc9f9..fb58776a9f6a 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -78,6 +78,7 @@ buildFHSEnv {
     glib
     gnutls
     gtk3
+    icu
     lcms2
     libevdev
     libgcrypt
