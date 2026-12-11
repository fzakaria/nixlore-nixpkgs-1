From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit: 1.13.11 -> 1.14.0
Date: Fri, 11 Dec 2026 18:07:48 +0000
Message-ID: <600938.patch.b4f8a8f7d504@nixpkgs.nixlore.dev>
In-Reply-To: <600938@nixpkgs.nixlore.dev>
References: <600938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600938/commits/b4f8a8f7d504e7ca26dadbdc63c7926146432e73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec0cb7f68eb8a6f5f62879ab2f87f34e1b0013d6)
---
 pkgs/by-name/li/livekit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
index b4e58c2f08e4..9e223186d6cb 100644
--- a/pkgs/by-name/li/livekit/package.nix
+++ b/pkgs/by-name/li/livekit/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit";
-  version = "1.13.11";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-01HXiAbZEdnDd5lYwFyStIcHUINiPimDu38HpXut2YQ=";
+    hash = "sha256-D1KKSnkfSazhBE6Ew/1rEDe4jz2ogz+BT7/f16pLyBE=";
   };
 
-  vendorHash = "sha256-8tQI9KRMV4YXAT1Hoz/hLJ4RD1G4MrSsqv5o3xXG9YY=";
+  vendorHash = "sha256-8yo4zfZ9RddZEv2MW9wV2OMWQ9n+u1au8lMG97/njOI=";
 
   subPackages = [ "cmd/server" ];
 
