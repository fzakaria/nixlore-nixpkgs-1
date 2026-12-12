From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asdf-astropy: 0.11.0 -> 0.12.0
Date: Sat, 12 Dec 2026 15:14:44 +0000
Message-ID: <601395.patch.4e5e613b3dac@nixpkgs.nixlore.dev>
In-Reply-To: <601395@nixpkgs.nixlore.dev>
References: <601395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601395/commits/4e5e613b3dacb7d04fb2505f8168be689b391d9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asdf-astropy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index e7bb9c4f1020..298096f5f0f8 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asdf-astropy";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "asdf-astropy";
     tag = finalAttrs.version;
-    hash = "sha256-dHi+VFMo5RcJAIExR8OFTljtG3P/VXT2jzkbBobwVKg=";
+    hash = "sha256-6xnk/Q9irk6SkhQ6JVmFWxuv/KDoWbcwPuJvl0XxqMI=";
   };
 
   postPatch = ''
