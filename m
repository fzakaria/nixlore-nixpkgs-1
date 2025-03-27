From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashrat: 1.23 -> 1.25
Date: Thu, 27 Mar 2025 22:46:46 +0000
Message-ID: <393853.patch.1a7fa05eb93f@nixpkgs.nixlore.dev>
In-Reply-To: <393853@nixpkgs.nixlore.dev>
References: <393853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393853/commits/1a7fa05eb93f637607926db6ebbd4ccf8947f270
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashrat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashrat/package.nix b/pkgs/by-name/ha/hashrat/package.nix
index 3c215d1e2474..9f4fd90d8c62 100644
--- a/pkgs/by-name/ha/hashrat/package.nix
+++ b/pkgs/by-name/ha/hashrat/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hashrat";
-  version = "1.23";
+  version = "1.25";
 
   src = fetchFromGitHub {
     owner = "ColumPaget";
     repo = "Hashrat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dDtn01eoODgRtsbEdtuXhib3fZLosP8ajJBGaG8Skss=";
+    hash = "sha256-nGaOVvy8caySohCGyGdnxXsv2DuqFPRi4JJLlZy+q8o=";
   };
 
   configureFlags = [ "--enable-xattr" ];
