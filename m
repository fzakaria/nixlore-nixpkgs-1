From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: add missing ldap3 dependency
Date: Fri, 26 Apr 2024 14:27:57 +0000
Message-ID: <306991.patch.a8129249a956@nixpkgs.nixlore.dev>
In-Reply-To: <306991@nixpkgs.nixlore.dev>
References: <306991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306991/commits/a8129249a956d973f18fe0d9793a2a0c191d0d78
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for, well, LDAP
---
 pkgs/servers/moonraker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
index 6a524d371313..d4cc61af2802 100644
--- a/pkgs/servers/moonraker/default.nix
+++ b/pkgs/servers/moonraker/default.nix
@@ -19,6 +19,7 @@ let
       dbus-next
       apprise
       python-periphery
+      ldap3
     ]
   );
 in stdenvNoCC.mkDerivation rec {
