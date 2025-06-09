From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beautifulsoup4: fix formatting
Date: Mon, 09 Jun 2025 14:27:35 +0000
Message-ID: <415322.patch.5bcfd98df44d@nixpkgs.nixlore.dev>
In-Reply-To: <415322@nixpkgs.nixlore.dev>
References: <415322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415322/commits/5bcfd98df44d8d7a6181dc70f0089eebdd5a5fa8
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beautifulsoup4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 4ca473b72b5d..72dbe6e438da 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     # backport test fix for behavior changes in libxml 2.14.3
     (fetchpatch {
       url = "https://git.launchpad.net/beautifulsoup/patch/?id=53d328406ec8c37c0edbd00ace3782be63e2e7e5";
-      excludes = ["CHANGELOG"];
+      excludes = [ "CHANGELOG" ];
       hash = "sha256-RtavbpnfT6x0A8L3tAvCXwKUpty1ASPGJKdks7evBr8=";
     })
   ];
