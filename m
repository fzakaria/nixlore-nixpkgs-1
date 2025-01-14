From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] emmet-language-server: add maintainer gepbird
Date: Tue, 14 Jan 2025 13:52:46 +0000
Message-ID: <373745.patch.84da75ee2c89@nixpkgs.nixlore.dev>
In-Reply-To: <373745@nixpkgs.nixlore.dev>
References: <373745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373745/commits/84da75ee2c89086c50b6e366f3bcd32612f96c4a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmet-language-server/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 2f75da2b24fc..390eaec28fd5 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -62,7 +62,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/olrtg/emmet-language-server";
     changelog = "https://github.com/olrtg/emmet-language-server/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
     mainProgram = "emmet-language-server";
   };
 })
