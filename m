From: "Eli Flanagan" <lull@sent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modsecurity_standalone: add myself as maintainer
Date: Fri, 19 Apr 2024 15:46:21 +0000
Message-ID: <305338.patch.7d45fefa40bb@nixpkgs.nixlore.dev>
In-Reply-To: <305338@nixpkgs.nixlore.dev>
References: <305338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305338/commits/7d45fefa40bb5cbc6663d566a041b3c37bfe8538
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this software at present and have an interest in maintaining it.
---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/tools/security/modsecurity/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index faa621e90559..2a7722f9cf02 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5681,6 +5681,12 @@
     githubId = 1148549;
     name = "Eelco Dolstra";
   };
+  eflanagan0 = {
+    email = "lull@sent.com";
+    github = "eflanagan0";
+    githubId = 163922304;
+    name = "Eli Flanagan";
+  };
   ehegnes = {
     email = "eric.hegnes@gmail.com";
     github = "ehegnes";
diff --git a/pkgs/tools/security/modsecurity/default.nix b/pkgs/tools/security/modsecurity/default.nix
index 23433ee05d93..c29782a0a4f3 100644
--- a/pkgs/tools/security/modsecurity/default.nix
+++ b/pkgs/tools/security/modsecurity/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     description = "Open source, cross-platform web application firewall (WAF)";
     license = licenses.asl20;
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
-    maintainers = with maintainers; [offline];
+    maintainers = with maintainers; [ eflanagan0 offline ];
     platforms   = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
