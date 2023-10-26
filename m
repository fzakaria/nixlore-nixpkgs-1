From: "Fatih Altinok" <fatihaltinok@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.1.104 -> 0.1.112
Date: Thu, 26 Oct 2023 13:44:53 +0000
Message-ID: <263595.patch.ebf8b2f1a494@nixpkgs.nixlore.dev>
In-Reply-To: <263595@nixpkgs.nixlore.dev>
References: <263595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263595/commits/ebf8b2f1a494aba2ba5b4dd83cfab53b5fa2214d
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/flyctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index 249be524add5..635e1461b2d9 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.1.104";
+  version = "0.1.112";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
-    hash = "sha256-iTizgA3MtcG6YN7aHaZF4UXT6jBKodsMxXG61UgDNaQ=";
+    hash = "sha256-d+qurwflHO76qSgquFPA2tsK4zBCybUXKKAAY2wsQZU=";
   };
 
-  vendorHash = "sha256-5Nu9XpYjlZHGazWTK7LmfnEGgewKa017PLHtV9HycD0=";
+  vendorHash = "sha256-ao52XVaxGW8vm2WzTl7dMhHCOGPIQYxPLE5Ng77XTwE=";
 
   subPackages = [ "." ];
 
