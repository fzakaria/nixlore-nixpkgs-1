From: "RoyDubnium" <72664566+RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: remove maintainer
Date: Thu, 24 Apr 2025 17:18:50 +0000
Message-ID: <401500.patch.b82e30c25156@nixpkgs.nixlore.dev>
In-Reply-To: <401500@nixpkgs.nixlore.dev>
References: <401500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401500/commits/b82e30c251566a88ef75e7b092f2ea53691a60d6
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index d2aac371a353..c469f7ff46d1 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -271,7 +271,6 @@ goBuild (finalAttrs: {
       dit7ya
       elohmeier
       prusnak
-      roydubnium
     ];
   };
 })
