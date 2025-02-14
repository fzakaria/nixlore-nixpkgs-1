From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gzdoom: add r4v3n6101 as maintainer zmusic: add r4v3n6101 as maintainer
Date: Fri, 14 Feb 2025 16:11:00 +0000
Message-ID: <382087.patch.f01992f743bb@nixpkgs.nixlore.dev>
In-Reply-To: <382087@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087/commits/f01992f743bb5ea7eb55300c23896821b16f385d
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix | 1 +
 pkgs/by-name/zm/zmusic/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index e0f3fbd2a66e..0a71bda14202 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -123,6 +123,7 @@ stdenv.mkDerivation rec {
       azahi
       lassulus
       Gliczy
+      r4v3n6101
     ];
   };
 }
diff --git a/pkgs/by-name/zm/zmusic/package.nix b/pkgs/by-name/zm/zmusic/package.nix
index c9f1cf10187d..e68cb3db7368 100644
--- a/pkgs/by-name/zm/zmusic/package.nix
+++ b/pkgs/by-name/zm/zmusic/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
       azahi
       lassulus
       Gliczy
+      r4v3n6101
     ];
   };
 }
