From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pkgs/stdenv/generic/check-meta.nix: add categories to metaTypes
Date: Sun, 07 Jul 2024 21:30:22 +0000
Message-ID: <325357.patch.07cb019db387@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/07cb019db3875a4b73c8355d948c8f78bc01fd26
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..056f8b02d1c4 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -320,6 +320,7 @@ let
     ];
     sourceProvenance = listOf attrs;
     maintainers = listOf (attrsOf any); # TODO use the maintainer type from lib/tests/maintainer-module.nix
+    categories = listOf lib.types.attrs;
     priority = int;
     pkgConfigModules = listOf str;
     inherit platforms;
