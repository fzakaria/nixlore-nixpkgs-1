From: "Amelia Hamilton" <AmeliaHamilton@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] removed mdDoc
Date: Tue, 22 Oct 2024 11:41:31 +0000
Message-ID: <350465.patch.6ffbd52e9cc4@nixpkgs.nixlore.dev>
In-Reply-To: <350465@nixpkgs.nixlore.dev>
References: <350465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350465/commits/6ffbd52e9cc4d2cf55c26ef2f1e79ff79a39a6bc
X-GitHub-Login: OnMoGa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index e6af74953260..6f35abb7cab2 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -109,7 +109,7 @@ in {
         extraConfig = mkOption {
           type = types.lines;
           default = "";
-          description = lib.mdDoc ''
+          description = ''
             These lines go to the end of the vhost verbatim.
           '';
         };
