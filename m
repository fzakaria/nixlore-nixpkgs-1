From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] anki-bin: add missing dependency on libxshmfence
Date: Fri, 16 May 2025 04:14:13 +0000
Message-ID: <407520.patch.5ffd9d5c1073@nixpkgs.nixlore.dev>
In-Reply-To: <407520@nixpkgs.nixlore.dev>
References: <407520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407520/commits/5ffd9d5c10732e6b62deb16e1a7b98ea4631dc91
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88f9a28518c675a06b8010b30e99b7351a31ccae)
---
 pkgs/games/anki/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 9fe7773702ef..11c03ec3bebe 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -91,6 +91,7 @@ let
         pkgs:
         (with pkgs; [
           xorg.libxkbfile
+          xorg.libxshmfence
           xcb-util-cursor-HEAD
           krb5
           zstd
