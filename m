From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.humanize: drop support for Python 3.8
Date: Sun, 06 Oct 2024 02:53:27 +0000
Message-ID: <346786.patch.18a1033fc8fa@nixpkgs.nixlore.dev>
In-Reply-To: <346786@nixpkgs.nixlore.dev>
References: <346786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346786/commits/18a1033fc8fa4f4905c7807d178e50135b8b3c99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luflosi <luflosi@luflosi.de>
---
 pkgs/development/python-modules/humanize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index 992eb3a859e6..e8fba82004d1 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "4.11.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "python-humanize";
