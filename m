From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstream-server-go: 1.7.0 -> 1.8.1
Date: Mon, 05 May 2025 02:10:44 +0000
Message-ID: <404259.patch.dce926822ba9@nixpkgs.nixlore.dev>
In-Reply-To: <404259@nixpkgs.nixlore.dev>
References: <404259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404259/commits/dce926822ba98382fb1fd7d152d9ee8c5626d008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certstream-server-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
index a6fac3934297..f95dcabf35db 100644
--- a/pkgs/by-name/ce/certstream-server-go/package.nix
+++ b/pkgs/by-name/ce/certstream-server-go/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule rec {
   pname = "certstream-server-go";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "d-Rickyy-b";
     repo = "certstream-server-go";
     tag = "v${version}";
-    hash = "sha256-iA4kwhGvAkRL0cMCfo0mdQYUZbWk3Y8xdb7jjjTaRFM=";
+    hash = "sha256-ashuwJjWrKjVtjPzBLmXX7EMFX0nlxs4B53pBP2G3Bo=";
   };
 
-  vendorHash = "sha256-S5uF+i5Qsgi3M7B7LbO7CDO2GkWXn4X8wK/hgSSedHo=";
+  vendorHash = "sha256-+7wL6JA5sNRNJQKelVkEVCZ5pqOlmn8o7Um2g6rsIlc=";
 
   ldflags = [
     "-s"
