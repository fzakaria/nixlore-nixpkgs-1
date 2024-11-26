From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snis: fix meta
Date: Tue, 26 Nov 2024 22:05:48 +0000
Message-ID: <359435.patch.3f22bc5e373d@nixpkgs.nixlore.dev>
In-Reply-To: <359435@nixpkgs.nixlore.dev>
References: <359435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359435/commits/3f22bc5e373d95540d4ccf9ef338b8b8e3253db8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snis/package.nix b/pkgs/by-name/sn/snis/package.nix
index 4db2fb5f3957..9da764aa1d32 100644
--- a/pkgs/by-name/sn/snis/package.nix
+++ b/pkgs/by-name/sn/snis/package.nix
@@ -26,7 +26,7 @@ buildEnv {
     done
   '';
 
-  meta = snis-unwrapped // {
+  meta = snis-unwrapped.meta // {
     hydraPlatforms = [ ];
   };
 }
