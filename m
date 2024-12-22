From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-bin: add missing dependency on libxshmfence
Date: Sun, 22 Dec 2024 16:57:58 +0000
Message-ID: <367407.patch.88f9a28518c6@nixpkgs.nixlore.dev>
In-Reply-To: <367407@nixpkgs.nixlore.dev>
References: <367407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367407/commits/88f9a28518c675a06b8010b30e99b7351a31ccae
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
