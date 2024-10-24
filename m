From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.qiskit: enable test
Date: Thu, 24 Oct 2024 13:23:35 +0000
Message-ID: <350943.patch.3bea411629e6@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/3bea411629e63b11308c3b88b8276f62989cdd4d
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 5e031defc070..81f154bfba50 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -66,8 +66,6 @@ buildPythonPackage rec {
     rustworkx
   ];
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
