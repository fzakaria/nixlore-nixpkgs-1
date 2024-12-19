From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srm-cuarzo: 0.10.0-1 -> 0.11.0-1
Date: Thu, 19 Dec 2024 00:02:44 +0000
Message-ID: <366370.patch.ad246af01eb1@nixpkgs.nixlore.dev>
In-Reply-To: <366370@nixpkgs.nixlore.dev>
References: <366370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366370/commits/ad246af01eb1e4d8a1e3a213e1263e4f9432ab03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srm-cuarzo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srm-cuarzo/package.nix b/pkgs/by-name/sr/srm-cuarzo/package.nix
index fd1d115ea763..b607960518c1 100644
--- a/pkgs/by-name/sr/srm-cuarzo/package.nix
+++ b/pkgs/by-name/sr/srm-cuarzo/package.nix
@@ -14,9 +14,9 @@
 }:
 stdenv.mkDerivation (self: {
   pname = "srm-cuarzo";
-  version = "0.10.0-1";
+  version = "0.11.0-1";
   rev = "v${self.version}";
-  hash = "sha256-qkJVVoGU07wwcPsrIJi1gkl0uJaZM42kAX8PFQ68HDM=";
+  hash = "sha256-9fs29Us2/Z6d4u0XHKaFUrjxuSDcp9zj+cyIlhAn0Eg=";
 
   src = fetchFromGitHub {
     inherit (self) rev hash;
