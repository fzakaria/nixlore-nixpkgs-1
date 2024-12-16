From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scapy: 2.6.0 -> 2.6.1
Date: Mon, 16 Dec 2024 15:38:42 +0000
Message-ID: <365633.patch.79dc43d5c82b@nixpkgs.nixlore.dev>
In-Reply-To: <365633@nixpkgs.nixlore.dev>
References: <365633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365633/commits/79dc43d5c82b4960f095924d9b5e8c64db280bb6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c44a42559f915c6d7a2b6377046ad7477beb274)
---
 pkgs/development/python-modules/scapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
index 77eb9ea5195a..5ab37196fcd6 100644
--- a/pkgs/development/python-modules/scapy/default.nix
+++ b/pkgs/development/python-modules/scapy/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "scapy";
-  version = "2.6.0";
+  version = "2.6.1";
   format = "setuptools";
 
   disabled = isPyPy;
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     owner = "secdev";
     repo = "scapy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-k/wfY5nq/txdiqj5gyHT9FSjnFzazDBawE3+aNe9zrQ=";
+    hash = "sha256-m2L30aEpPp9cfW652yd+0wFkNlMij6FF1RzWZbwJ79A=";
   };
 
   patches = [ ./find-library.patch ];
