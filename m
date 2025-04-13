From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: Add librealsense dependency
Date: Sun, 13 Apr 2025 03:57:07 +0000
Message-ID: <398274.patch.a453c340ee92@nixpkgs.nixlore.dev>
In-Reply-To: <398274@nixpkgs.nixlore.dev>
References: <398274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398274/commits/a453c340ee9241b68963d250a9e125e08714f1f9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for WMR support
---
 pkgs/by-name/en/envision/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 19a4fce1f80a..d1e8b798d02a 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -65,6 +65,7 @@ buildFHSEnv {
           lz4.dev
           tbb
           libxkbcommon
+          librealsense
           boost
           glew
         ])
