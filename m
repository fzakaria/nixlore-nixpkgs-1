From: "Diego Pontoriero" <74719+diegs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graphite-cli: add diegs as a maintainer
Date: Wed, 14 Feb 2024 01:48:12 +0000
Message-ID: <288697.patch.022f67c44b59@nixpkgs.nixlore.dev>
In-Reply-To: <288697@nixpkgs.nixlore.dev>
References: <288697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288697/commits/022f67c44b593903487619d251b044de191f0959
X-GitHub-Login: diegs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphite-cli/package.nix b/pkgs/by-name/gr/graphite-cli/package.nix
index 6c490d665028..7253305b9fa8 100644
--- a/pkgs/by-name/gr/graphite-cli/package.nix
+++ b/pkgs/by-name/gr/graphite-cli/package.nix
@@ -42,6 +42,6 @@ buildNpmPackage rec {
     homepage = "https://graphite.dev/docs/graphite-cli";
     license = lib.licenses.unfree; # no license specified
     mainProgram = "gt";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ diegs ];
   };
 }
