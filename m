From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/bandit/default.nix
Date: Sat, 09 Dec 2023 21:47:47 +0000
Message-ID: <273208.patch.f4f43e5f52ae@nixpkgs.nixlore.dev>
In-Reply-To: <273208@nixpkgs.nixlore.dev>
References: <273208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273208/commits/f4f43e5f52ae67d36f96eccfc9137ddc04648222
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for Python 3.7 was removed from badit due to Python 3.7 being EOL

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/development/python-modules/bandit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
index f99295542330..7d7464ec74da 100644
--- a/pkgs/development/python-modules/bandit/default.nix
+++ b/pkgs/development/python-modules/bandit/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   version = "1.7.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
