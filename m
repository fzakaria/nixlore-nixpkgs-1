From: "Anthony Loop" <anthony@aloop.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: add ldap3 dependency to fix ldap support
Date: Sun, 01 Dec 2024 00:29:38 +0000
Message-ID: <360617.patch.6e80d5ccb425@nixpkgs.nixlore.dev>
In-Reply-To: <360617@nixpkgs.nixlore.dev>
References: <360617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360617/commits/6e80d5ccb4258b4b322842e29a31260111751e4c
X-GitHub-Login: aloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicale/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 974521ea44f0..cba1ab45c9a4 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
       pika
       python-dateutil
       pytz # https://github.com/Kozea/Radicale/issues/816
+      ldap3
     ]
     ++ passlib.optional-dependencies.bcrypt;
 
