From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wg-access-server: bugfix dns.enabled (yaml)
Date: Fri, 01 Nov 2024 11:00:55 +0000
Message-ID: <352839.patch.a58c8fee1e26@nixpkgs.nixlore.dev>
In-Reply-To: <352839@nixpkgs.nixlore.dev>
References: <352839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352839/commits/a58c8fee1e265904132803d4d4d8c1d9c56dee71
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wg-access-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
index 5876699924b2..cd05cd06154f 100644
--- a/nixos/modules/services/networking/wg-access-server.nix
+++ b/nixos/modules/services/networking/wg-access-server.nix
@@ -18,7 +18,7 @@ in
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
         options = {
-          dns.enable = mkOption {
+          dns.enabled = mkOption {
             type = types.bool;
             default = true;
             description = ''
