From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost: boost191 -> boost192
Date: Sat, 12 Dec 2026 14:40:42 +0000
Message-ID: <601382.patch.5d685af2b252@nixpkgs.nixlore.dev>
In-Reply-To: <601382@nixpkgs.nixlore.dev>
References: <601382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601382/commits/5d685af2b252d1f98212217f8aa10d3b6ef56298
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3eeaa811b8c..d4f5ec08ad44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4947,7 +4947,7 @@ with pkgs;
     boost193
     ;
 
-  boost = boost191;
+  boost = boost192;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
