From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] s6-portable-utils: 2.3.0.2 -> 2.3.0.3
Date: Mon, 06 Nov 2023 14:59:37 +0000
Message-ID: <265861.patch.3631ef33185a@nixpkgs.nixlore.dev>
In-Reply-To: <265861@nixpkgs.nixlore.dev>
References: <265861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265861/commits/3631ef33185a0e57d2e58433bb651917060e940a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-portable-utils/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index 759731bfe1b1..b02628ad806e 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -4,8 +4,8 @@ with skawarePackages;
 
 buildPackage {
   pname = "s6-portable-utils";
-  version = "2.3.0.2";
-  sha256 = "hxQmkTTwEmUNqsBA5WRjct6lZYucDYmnygO7Kr7E0eg=";
+  version = "2.3.0.3";
+  sha256 = "PkSSBV0WDCX7kBU/DvwnfX1Sv5gbvj6i6d/lHEk1Yf8=";
 
   description = "A set of tiny general Unix utilities optimized for simplicity and small size";
 
