From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.telegram-text: drop support for python 3.7
Date: Fri, 19 Jan 2024 03:06:27 +0000
Message-ID: <281940.patch.f3e17f3b0c75@nixpkgs.nixlore.dev>
In-Reply-To: <281940@nixpkgs.nixlore.dev>
References: <281940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281940/commits/f3e17f3b0c7515f9e5b20d0f9cc456e20fe0d047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telegram-text/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/telegram-text/default.nix b/pkgs/development/python-modules/telegram-text/default.nix
index 5ab09ea41c3d..ca37dde8fb86 100644
--- a/pkgs/development/python-modules/telegram-text/default.nix
+++ b/pkgs/development/python-modules/telegram-text/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pname = "telegram-text";
   version = "0.2.0";
   pyproject = true;
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "SKY-ALIN";
