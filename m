From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trustymail: 1.0.0 -> 1.1.0
Date: Thu, 20 Feb 2025 22:08:38 +0000
Message-ID: <383767.patch.66b63abba0c6@nixpkgs.nixlore.dev>
In-Reply-To: <383767@nixpkgs.nixlore.dev>
References: <383767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383767/commits/66b63abba0c6b7c9ac1d0a6da1a87553ef50ad6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trustymail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trustymail/package.nix b/pkgs/by-name/tr/trustymail/package.nix
index 34423bbbfefa..38c1ae1066d3 100644
--- a/pkgs/by-name/tr/trustymail/package.nix
+++ b/pkgs/by-name/tr/trustymail/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "trustymail";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cisagov";
     repo = "trustymail";
     tag = "v${version}";
-    hash = "sha256-Zkw+NfeVtIArrBxR1qR9bAQe5yd7mAtNiT0x5Mqr3Ic=";
+    hash = "sha256-t8Z/jMCqxqCpurQWejT7tnW9l0xMkgsD6Dfe5PZ9OqA=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to scan domains and return data based on trustworthy email best practices";
     homepage = "https://github.com/cisagov/trustymail";
-    changelog = "https://github.com/cisagov/trustymail/releases/tag/v${version}";
+    changelog = "https://github.com/cisagov/trustymail/releases/tag/${src.tag}";
     license = with licenses; [ cc0 ];
     maintainers = with maintainers; [ fab ];
     mainProgram = "trustymail";
