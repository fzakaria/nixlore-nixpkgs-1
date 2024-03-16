From: "Nghia Tran Trong" <80335335+emladevops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Sat, 16 Mar 2024 05:12:46 +0000
Message-ID: <296344.patch.af44c5558d75@nixpkgs.nixlore.dev>
In-Reply-To: <296344@nixpkgs.nixlore.dev>
References: <296344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296344/commits/af44c5558d7596350087f56b8118d44a50028475
X-GitHub-Login: beobuild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 4b9d5e1aa3d0..c8f1115ef081 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -53,7 +53,7 @@ in
 
     src = fetchzip {
       url = "https://github.com/koekeishiya/yabai/releases/download/v${version}/yabai-v${version}.tar.gz";
-      hash = "sha256-L82N0IaC2OAZVhmu9NALencK78FeCZI2cWJyNkGH2vQ=";
+      hash = "sha256-04219vyhlz92awrsg0bjxkw9r5pn9xvjpzp49jliwkpbgvlvb0qj=";
     };
 
     nativeBuildInputs = [
