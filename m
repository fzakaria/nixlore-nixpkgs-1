From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.qiskit: detele optional inputs
Date: Thu, 24 Oct 2024 13:23:36 +0000
Message-ID: <350943.patch.dbd041f3d589@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/dbd041f3d58994e11ed1b4326cd96109b3c7f785
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 81f154bfba50..fd1be6279233 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -22,12 +22,6 @@
   stevedore,
   typing-extensions,
   symengine,
-  # Optional inputs
-  withOptionalPackages ? true,
-  qiskit-finance,
-  qiskit-machine-learning,
-  qiskit-nature,
-  qiskit-optimization,
 }:
 buildPythonPackage rec {
   pname = "qiskit";
