From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.lantern: update license
Date: Thu, 14 Nov 2024 07:33:42 +0000
Message-ID: <355841.patch.dfedbb6088c9@nixpkgs.nixlore.dev>
In-Reply-To: <355841@nixpkgs.nixlore.dev>
References: <355841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355841/commits/dfedbb6088c95b5c163010103dacef4a61a5565e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

license was changed to agpl3 in the 0.4.0 release

https://github.com/lanterndata/lantern/commit/7ed99eb2b839b7d718818cce4fdcfe9d66e7f6b3
---
 pkgs/servers/sql/postgresql/ext/lantern.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
index 0138594cd105..2a3acbd5f354 100644
--- a/pkgs/servers/sql/postgresql/ext/lantern.nix
+++ b/pkgs/servers/sql/postgresql/ext/lantern.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PostgreSQL vector database extension for building AI applications";
     homepage = "https://lantern.dev/";
     changelog = "https://github.com/lanterndata/lantern/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = licenses.bsl11;
+    license = licenses.agpl3Only;
     maintainers = [ ];
     platforms = postgresql.meta.platforms;
     # error: use of undeclared identifier 'aligned_alloc'
