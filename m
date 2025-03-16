From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: remove unused argument
Date: Sun, 16 Mar 2025 13:55:29 +0000
Message-ID: <390390.patch.dfb0d4fd7c4c@nixpkgs.nixlore.dev>
In-Reply-To: <390390@nixpkgs.nixlore.dev>
References: <390390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390390/commits/dfb0d4fd7c4ccffaa141aca6f62c696d6cbc12a4
X-GitHub-Login: wolfgangwalther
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
