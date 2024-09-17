From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nagios: 4.5.4 -> 4.5.7
Date: Tue, 17 Sep 2024 18:36:57 +0000
Message-ID: <342602.patch.15b0f8ae2aee@nixpkgs.nixlore.dev>
In-Reply-To: <342602@nixpkgs.nixlore.dev>
References: <342602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342602/commits/15b0f8ae2aeeeaa6c61c5f3081948cd5b4f13ba8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NagiosEnterprises/nagioscore/compare/nagios-4.5.4...nagios-4.5.7
---
 pkgs/by-name/na/nagios/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
index 5be665a8e222..ab450db281c8 100644
--- a/pkgs/by-name/na/nagios/package.nix
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nagios";
-  version = "4.5.4";
+  version = "4.5.7";
 
   src = fetchFromGitHub {
     owner = "NagiosEnterprises";
     repo = "nagioscore";
     rev = "refs/tags/nagios-${finalAttrs.version}";
-    hash = "sha256-QZKSVjaOUDmsQwOlJSTQgy8BuTZ5tcDaJB0a6KttrdU=";
+    hash = "sha256-Xibx2MwlXr+6vOCKBzgacgbnFfOnAGsSjxCj2XRRQ5c=";
   };
 
   patches = [ ./nagios.patch ];
