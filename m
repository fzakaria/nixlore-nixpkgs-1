From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autosuspend: drop support for older versions of python
Date: Mon, 29 Apr 2024 17:41:38 +0000
Message-ID: <307804.patch.3b7eb42bff75@nixpkgs.nixlore.dev>
In-Reply-To: <307804@nixpkgs.nixlore.dev>
References: <307804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307804/commits/3b7eb42bff7550309177ba5a263fad262d4c8644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anthony Roussel <anthony@roussel.dev>
---
 pkgs/by-name/au/autosuspend/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index 3b9246a3fbd4..63f4c07c289f 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -9,7 +9,7 @@ python3.pkgs.buildPythonApplication rec {
   pname = "autosuspend";
   version = "7.0.0";
 
-  disabled = python3.pythonOlder "3.8";
+  disabled = python3.pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "languitar";
