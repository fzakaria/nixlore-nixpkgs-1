From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olive-editor: fix eval
Date: Tue, 29 Apr 2025 09:25:08 +0000
Message-ID: <402780.patch.7886dc03bed1@nixpkgs.nixlore.dev>
In-Reply-To: <402780@nixpkgs.nixlore.dev>
References: <402780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402780/commits/7886dc03bed13f0378d1c8750d81c2b1cade13a5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #402773
---
 pkgs/applications/video/olive-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index b3cd3512a74d..55cc0d18cfae 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -27,7 +27,7 @@ let
     version = "2.4.15.0";
     src = (
       old.src.override {
-        rev = "v${version}";
+        tag = "v${version}";
         hash = "sha256-I2/JPmUBDb0bw7qbSZcAkYHB2q2Uo7En7ZurMwWhg/M=";
       }
     );
