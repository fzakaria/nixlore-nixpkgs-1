From: "Davi Reis" <dreisss.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zed-mono: fixed package call at all-packages.nix
Date: Wed, 10 Jan 2024 14:49:47 +0000
Message-ID: <280043.patch.6933f9869f84@nixpkgs.nixlore.dev>
In-Reply-To: <280043@nixpkgs.nixlore.dev>
References: <280043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280043/commits/6933f9869f84c74a199a6dbe00ee50c29e0f792d
X-GitHub-Login: dreisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f9c18a86d40..103c9ea39a34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42038,5 +42038,5 @@ with pkgs;
 
   zed-sans = callPackage ../data/fonts/zed-sans { };
 
-  zed-mono = callPackage .../data/fonts/zed-mono { };
+  zed-mono = callPackage ../data/fonts/zed-mono { };
 }
