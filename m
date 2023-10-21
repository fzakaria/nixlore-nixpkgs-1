From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python311Packages.home-assistant-chip-clusters: improve import coverage
Date: Sat, 21 Oct 2023 11:39:43 +0000
Message-ID: <262521.patch.01f92c3be8c2@nixpkgs.nixlore.dev>
In-Reply-To: <262521@nixpkgs.nixlore.dev>
References: <262521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262521/commits/01f92c3be8c24c6eba5c8bfa6808c454d5f01855
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-clusters/default.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-clusters/default.nix b/pkgs/development/python-modules/home-assistant-chip-clusters/default.nix
index d91b01f52cc9..d112e1e0db48 100644
--- a/pkgs/development/python-modules/home-assistant-chip-clusters/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-clusters/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [
     "chip.clusters"
+    "chip.clusters.ClusterObjects"
+    "chip.tlv"
   ];
 
   doCheck = false; # no tests
