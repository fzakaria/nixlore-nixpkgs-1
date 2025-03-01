From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: mark as broken
Date: Sat, 01 Mar 2025 21:34:04 +0000
Message-ID: <386222.patch.0270ed4ff6a4@nixpkgs.nixlore.dev>
In-Reply-To: <386222@nixpkgs.nixlore.dev>
References: <386222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386222/commits/0270ed4ff6a4528e31d035017f924d18af791959
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 794ce30a59bd..dce288357ce2 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -187,5 +187,6 @@ buildFHSEnv {
 
   meta = envision-unwrapped.meta // {
     description = "${envision-unwrapped.meta.description} (with build environment)";
+    broken = true;
   };
 }
