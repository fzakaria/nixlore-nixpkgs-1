From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] morgen: fix update script
Date: Thu, 13 Mar 2025 18:33:20 +0000
Message-ID: <389592.patch.7630ef89a83a@nixpkgs.nixlore.dev>
In-Reply-To: <389592@nixpkgs.nixlore.dev>
References: <389592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389592/commits/7630ef89a83aab34f953f4846467a8b2d2a07b5f
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morgen/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/morgen/update.sh b/pkgs/by-name/mo/morgen/update.sh
index e12f86a04bbc..6eda4e9d8c38 100755
--- a/pkgs/by-name/mo/morgen/update.sh
+++ b/pkgs/by-name/mo/morgen/update.sh
@@ -23,4 +23,4 @@ echo "Latest version of Morgen is $latestVersion"
 update-source-version morgen "$latestVersion"
 
 # Fetch and update the hash
-nix-prefetch-url --unpack "https://dl.todesktop.com/210203cqcj00tw1/versions/${latestVersion}/linux/deb"
+nix-prefetch-url "https://dl.todesktop.com/210203cqcj00tw1/versions/${latestVersion}/linux/deb"
