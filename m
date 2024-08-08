From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] remove unused fetchpatch
Date: Thu, 08 Aug 2024 01:25:13 +0000
Message-ID: <333125.patch.85042a6ba210@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/85042a6ba210ea772d686ccbd7ae9a8a906330e8
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 1556a3bf19e9..24a55436d93d 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -1,6 +1,5 @@
 { binaryen
 , fetchFromGitHub
-, fetchpatch
 , lib
 , lldap
 , nixosTests
