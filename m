From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Clean up
Date: Thu, 08 Aug 2024 01:25:10 +0000
Message-ID: <333125.patch.905e881b807e@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/905e881b807e55c1377b285c97c40db5ef339a8f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/ldap/lldap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 0ffb189e6165..87dc81f6ed44 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -26,8 +26,6 @@ let
     src = fetchFromGitHub {
       owner = "lldap";
       repo = "lldap";
-      # rev = "v${version}";
-      # hash = "";
       rev = "6aa9303339ac1793b4be9ae01c56a6369a5d77f0";
       hash = "sha256-UbkpnPvDoTaioB0g1HBvRczqUEuPlVuH1gIVBU07RpY=";
     };
