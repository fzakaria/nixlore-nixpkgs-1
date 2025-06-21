From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailman: add missing standard-nntplib dependency
Date: Sat, 21 Jun 2025 08:18:09 +0000
Message-ID: <418664.patch.82bdd923e53d@nixpkgs.nixlore.dev>
In-Reply-To: <418664@nixpkgs.nixlore.dev>
References: <418664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418664/commits/82bdd923e53dd616609f7142c8a6b7f64bd3bfe4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required with Python 3.13.
---
 pkgs/servers/mail/mailman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index cb5dc354cf74..d008f2389d62 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
     python-dateutil
     requests
     sqlalchemy
+    standard-nntplib
     zope-component
     zope-configuration
   ];
