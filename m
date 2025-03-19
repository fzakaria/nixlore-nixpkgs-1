From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.7
Date: Wed, 19 Mar 2025 23:41:57 +0000
Message-ID: <391404.patch.7d76034af80c@nixpkgs.nixlore.dev>
In-Reply-To: <391404@nixpkgs.nixlore.dev>
References: <391404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391404/commits/7d76034af80cc62f70d6c64a986e772b954d9f1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index c95600e836c4..24b537de7546 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "stalwart-mail";
-  version = "0.11.6-unstable-2025-02-04";
+  version = "0.11.7";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
