From: "TakWolf" <takwolf@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.langcodes: 3.3.0 -> 3.4.0
Date: Thu, 06 Jun 2024 09:57:42 +0000
Message-ID: <317702.patch.5d8d0b65a32c@nixpkgs.nixlore.dev>
In-Reply-To: <317702@nixpkgs.nixlore.dev>
References: <317702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317702/commits/5d8d0b65a32cb608aec5130daa4432b460fd6d2a
X-GitHub-Login: TakWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langcodes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langcodes/default.nix b/pkgs/development/python-modules/langcodes/default.nix
index fc2f51f9c87a..04c9de8dd8ed 100644
--- a/pkgs/development/python-modules/langcodes/default.nix
+++ b/pkgs/development/python-modules/langcodes/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "langcodes";
-  version = "3.3.0";
+  version = "3.4.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "794d07d5a28781231ac335a1561b8442f8648ca07cd518310aeb45d6f0807ef6";
+    sha256 = "sha256-rlp30aAdDR6RhUpnGJCJK3zpq7YBq3Mn/FyHT4meGXk=";
   };
 
   nativeBuildInputs = [ poetry-core ];
