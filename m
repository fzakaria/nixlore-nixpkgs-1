From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaggle: unbreak
Date: Fri, 02 May 2025 17:31:07 +0000
Message-ID: <403690.patch.29f4c3cf9460@nixpkgs.nixlore.dev>
In-Reply-To: <403690@nixpkgs.nixlore.dev>
References: <403690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403690/commits/29f4c3cf9460428908a4904b3510b5ff6c026e82
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index d03fe081a593..7d61254006cb 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -16,6 +16,7 @@
   tqdm,
   urllib3,
   webencodings,
+  protobuf,
 }:
 
 buildPythonPackage rec {
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     tqdm
     urllib3
     webencodings
+    protobuf
   ];
 
   # Tests try to access the network.
