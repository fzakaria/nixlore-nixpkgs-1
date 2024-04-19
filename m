From: "Sebastian Rutofski" <kontakt@sebastian-rutofski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wluma: 4.3.0 -> 4.4.0
Date: Fri, 19 Apr 2024 11:33:02 +0000
Message-ID: <305288.patch.1cbeb89fb58f@nixpkgs.nixlore.dev>
In-Reply-To: <305288@nixpkgs.nixlore.dev>
References: <305288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305288/commits/1cbeb89fb58fb5a0aec16c00d80ddcee6254c0b4
X-GitHub-Login: SebRut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maximbaz/wluma/releases/tag/4.4.0
---
 pkgs/tools/wayland/wluma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
index 07142210c303..e160ad3e65ec 100644
--- a/pkgs/tools/wayland/wluma/default.nix
+++ b/pkgs/tools/wayland/wluma/default.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wluma";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "maximbaz";
