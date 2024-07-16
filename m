From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] odoo: add missing geoip2 dependency
Date: Tue, 16 Jul 2024 19:56:55 +0000
Message-ID: <327729.patch.77977ae4adab@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/77977ae4adab9d2957ee89489e3bd4fd90f7fae6
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
index e3b0c77ec7ec..fe3a7aed3681 100644
--- a/pkgs/by-name/od/odoo/package.nix
+++ b/pkgs/by-name/od/odoo/package.nix
@@ -52,6 +52,7 @@ in python.pkgs.buildPythonApplication rec {
     docutils-0_17  # sphinx has a docutils requirement >= 18
     ebaysdk
     freezegun
+    geoip2
     gevent
     greenlet
     idna
