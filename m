From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dark-mode-notify: add meta.mainProgram
Date: Sat, 04 Nov 2023 07:51:37 +0000
Message-ID: <265403.patch.234ba8ba36bb@nixpkgs.nixlore.dev>
In-Reply-To: <265403@nixpkgs.nixlore.dev>
References: <265403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265403/commits/234ba8ba36bb9c1c9a3369fa582489df8e49ae53
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dark-mode-notify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/dark-mode-notify/package.nix b/pkgs/by-name/da/dark-mode-notify/package.nix
index 31d1a2c8d8b9..777400e8057c 100644
--- a/pkgs/by-name/da/dark-mode-notify/package.nix
+++ b/pkgs/by-name/da/dark-mode-notify/package.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation (final: {
     platforms = [ "aarch64-darwin" ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ YorikSar ];
+    mainProgram = "dark-mode-notify";
   };
 })
