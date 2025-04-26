From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprun-cli: 0.0.2 -> 0.3.2
Date: Sat, 26 Apr 2025 02:48:04 +0000
Message-ID: <401933.patch.58101daa57f4@nixpkgs.nixlore.dev>
In-Reply-To: <401933@nixpkgs.nixlore.dev>
References: <401933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401933/commits/58101daa57f4784905fc9e947a9a9d772b7a9b81
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fujiwara/apprun-cli/compare/v0.0.2...v0.3.2

Changelog: https://github.com/fujiwara/apprun-cli/blob/v0.3.2/CHANGELOG.md
---
 pkgs/by-name/ap/apprun-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
index 1f2d7f5ced4e..1ae19d83a0c5 100644
--- a/pkgs/by-name/ap/apprun-cli/package.nix
+++ b/pkgs/by-name/ap/apprun-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "apprun-cli";
-  version = "0.0.2";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "fujiwara";
     repo = "apprun-cli";
     tag = "v${version}";
-    hash = "sha256-SvFShjAHjIKhz/YolgmFeaAxflh3FRPEZDx57+AtXeQ=";
+    hash = "sha256-k8ZFDWIuUjYqDIm7JdiqjeF2qaPX0SaOgqk4oud09Lc=";
   };
 
-  vendorHash = "sha256-pz97Eihc/6b2J+JuEZJQoqBkKtf1J5XbSFMQa1CJrRo=";
+  vendorHash = "sha256-WQRDkxL52RQmZn2aeE13pU4YGk8UjuZtS1lTNb53/hQ=";
 
   ldflags = [
     "-s"
