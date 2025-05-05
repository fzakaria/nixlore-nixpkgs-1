From: "Riyyi" <Riyyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in nextcloud.nix example
Date: Mon, 05 May 2025 08:49:20 +0000
Message-ID: <404314.patch.5540b31c3f99@nixpkgs.nixlore.dev>
In-Reply-To: <404314@nixpkgs.nixlore.dev>
References: <404314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404314/commits/5540b31c3f996404b680914c4adf38bcce7418d7
X-GitHub-Login: Riyyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 5f34d74cd71f..65845156fc49 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -382,7 +382,7 @@ in
       '';
       example = literalExpression ''
         {
-          inherit (pkgs.nextcloud31Packages.apps) mail calendar contact;
+          inherit (pkgs.nextcloud31Packages.apps) mail calendar contacts;
           phonetrack = pkgs.fetchNextcloudApp {
             name = "phonetrack";
             sha256 = "0qf366vbahyl27p9mshfma1as4nvql6w75zy2zk5xwwbp343vsbc";
