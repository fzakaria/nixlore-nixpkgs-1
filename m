From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sogo: add note to also update sogo
Date: Fri, 01 Dec 2023 10:45:45 +0000
Message-ID: <271416.patch.dffb8b1a59b9@nixpkgs.nixlore.dev>
In-Reply-To: <271416@nixpkgs.nixlore.dev>
References: <271416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271416/commits/dffb8b1a59b922882a2a364ff60a6b15637656f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4642f4659af7a2b98e41a9fe2d2b7a22f39c3a72)
---
 pkgs/servers/web-apps/sogo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
index b08b2adcd234..9d2be51a548e 100644
--- a/pkgs/servers/web-apps/sogo/default.nix
+++ b/pkgs/servers/web-apps/sogo/default.nix
@@ -7,6 +7,7 @@ gnustep.stdenv.mkDerivation rec {
   pname = "SOGo";
   version = "5.9.0";
 
+  # always update the sope package as well, when updating sogo
   src = fetchFromGitHub {
     owner = "inverse-inc";
     repo = pname;
