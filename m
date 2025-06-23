From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] garage: add adamcstephens as maintainer
Date: Mon, 23 Jun 2025 21:50:23 +0000
Message-ID: <419392.patch.70db913431b1@nixpkgs.nixlore.dev>
In-Reply-To: <419392@nixpkgs.nixlore.dev>
References: <419392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419392/commits/70db913431b12b3914407d7fa87c86b462b06529
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index b325748cc6fa..b1b12d26eebb 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -100,6 +100,7 @@ let
         homepage = "https://garagehq.deuxfleurs.fr";
         license = lib.licenses.agpl3Only;
         maintainers = with lib.maintainers; [
+          adamcstephens
           nickcao
           _0x4A6F
           teutat3s
