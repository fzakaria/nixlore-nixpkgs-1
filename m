From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] postgresql: remove unused argument
Date: Thu, 20 Mar 2025 20:37:42 +0000
Message-ID: <391655.patch.dfb0d4fd7c4c@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/dfb0d4fd7c4ccffaa141aca6f62c696d6cbc12a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally introduced in 247053e.
---
 pkgs/servers/sql/postgresql/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 1e363319b792..8cf66d662e01 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -39,7 +39,6 @@ let
       makeWrapper,
       pkg-config,
       removeReferencesTo,
-      buildPackages,
 
       # passthru
       buildEnv,
