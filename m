From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
Date: Tue, 12 Nov 2024 15:26:39 +0000
Message-ID: <355457.patch.a8892ad6ae1c@nixpkgs.nixlore.dev>
In-Reply-To: <355457@nixpkgs.nixlore.dev>
References: <355457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355457/commits/a8892ad6ae1c3fcf281567cad7f292570eab3932
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 697ef3c0651d..c83f668243f9 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -251,7 +251,7 @@ let
           lib.fakeHash
         else
           # x86_64-darwin
-          lib.fakeHash;
+          "sha256-VDrqS9YByYxboF6AcjAR0BRZa5ioGgX1pjx09zPfWTE=";
       outputHashAlgo = "sha256";
 
     };
