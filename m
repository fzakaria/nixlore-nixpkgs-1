From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python311Packages.django-pwa: fix pythonImportsCheck typo
Date: Mon, 27 May 2024 22:57:16 +0000
Message-ID: <315204.patch.f9ba61be4069@nixpkgs.nixlore.dev>
In-Reply-To: <315204@nixpkgs.nixlore.dev>
References: <315204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315204/commits/f9ba61be40698cdf16478c2a92a46f10ed6a8a7e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-pwa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-pwa/default.nix b/pkgs/development/python-modules/django-pwa/default.nix
index 134a84852f66..0e8d3c9c5953 100644
--- a/pkgs/development/python-modules/django-pwa/default.nix
+++ b/pkgs/development/python-modules/django-pwa/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
-  pyImportCheck = [ "pwa" ];
+  pythonImportsCheck = [ "pwa" ];
 
   checkPhase = ''
     runHook preCheck
