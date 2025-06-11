From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: remove myself from maintainers
Date: Wed, 11 Jun 2025 11:12:03 +0000
Message-ID: <415824.patch.574e1c3eed70@nixpkgs.nixlore.dev>
In-Reply-To: <415824@nixpkgs.nixlore.dev>
References: <415824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415824/commits/574e1c3eed70d531c9cb07102be4899636c86688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5985d3fcec332458cfe86b5d7a9ba2ce63b42c26)
---
 pkgs/by-name/fl/flyctl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 3315d731f91a..c7b0e94c67fd 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -77,7 +77,6 @@ buildGoModule rec {
       jsierles
       techknowlogick
       RaghavSood
-      teutat3s
     ];
     mainProgram = "flyctl";
   };
