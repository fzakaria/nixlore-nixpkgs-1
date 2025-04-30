From: "1adept" <69433209+1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] foot: use tag over rev in fetcher
Date: Wed, 30 Apr 2025 14:42:15 +0000
Message-ID: <403074.patch.699c94448577@nixpkgs.nixlore.dev>
In-Reply-To: <403074@nixpkgs.nixlore.dev>
References: <403074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403074/commits/699c9444857729da85237bc1736aec785d8cc7ee
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index a796a807b96c..5d4a9a6a87a8 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -103,8 +103,8 @@ stdenv.mkDerivation {
     domain = "codeberg.org";
     owner = "dnkl";
     repo = "foot";
-    rev = version;
     hash = "sha256-OCDFfOEyE8CrgisswSfPXH1rNoaM1C1ztm9R77P0MOk=";
+    tag = version;
   };
 
   separateDebugInfo = true;
