From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
Date: Thu, 07 Dec 2023 13:01:14 +0000
Message-ID: <272676.patch.a0f7af6b2ee4@nixpkgs.nixlore.dev>
In-Reply-To: <272676@nixpkgs.nixlore.dev>
References: <272676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272676/commits/a0f7af6b2ee46b59524318b4d7838089eb2b7d5f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Uri Baghin <uri@canva.com>
(cherry picked from commit dd854492117036e0c218d63ba3a5b2894cf7ce89)
---
 pkgs/development/tools/build-managers/bazel/bazel_6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index 8bf76db45293..a32c2fc536b6 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -141,7 +141,7 @@ let
     '';
   };
 
-  # Sript-based interpreters in shebangs aren't guaranteed to work,
+  # Script-based interpreters in shebangs aren't guaranteed to work,
   # especially on MacOS. So let's produce a binary
   bashWithDefaultShellUtils = stdenv.mkDerivation {
     name = "bash";
