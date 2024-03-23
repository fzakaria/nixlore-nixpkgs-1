From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] bitlbee-mastodon: update homepage
Date: Sat, 23 Mar 2024 20:46:57 +0000
Message-ID: <298443.patch.dd5a13654946@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/dd5a13654946ed5b4405df84acee34e6e7bdbf7d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/bitlbee-mastodon/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
index 3e09a6aa25b8..6888ae191ac7 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Bitlbee plugin for Mastodon";
-    homepage = "https://alexschroeder.ch/cgit/bitlbee-mastodon/about";
+    homepage = "https://src.alexschroeder.ch/bitlbee-mastodon.git";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jpotier ];
     platforms = lib.platforms.linux;
