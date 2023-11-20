From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
Date: Mon, 20 Nov 2023 01:04:12 +0000
Message-ID: <268614.patch.dd8544921170@nixpkgs.nixlore.dev>
In-Reply-To: <268614@nixpkgs.nixlore.dev>
References: <268614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268614/commits/dd854492117036e0c218d63ba3a5b2894cf7ce89
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Uri Baghin <uri@canva.com>
---
 pkgs/development/tools/build-managers/bazel/bazel_6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index 9aee8c394f5c..fb1f4a8f319c 100644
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
