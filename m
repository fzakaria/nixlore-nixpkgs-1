From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.google-cloud-artifact-registry: refactor
Date: Fri, 23 Feb 2024 20:01:38 +0000
Message-ID: <290961.patch.d93fb37c335a@nixpkgs.nixlore.dev>
In-Reply-To: <290961@nixpkgs.nixlore.dev>
References: <290961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290961/commits/d93fb37c335ac217fc48650919fe489fb2498bd6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-artifact-registry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
index 01bf9da078dd..7bf3e64e7b14 100644
--- a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
+++ b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
@@ -1,9 +1,9 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , fetchPypi
 , google-api-core
 , google-auth
 , grpc-google-iam-v1
+, lib
 , proto-plus
 , protobuf
 , pytestCheckHook
