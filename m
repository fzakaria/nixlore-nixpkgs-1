From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeymarker: 0.2.1 -> 0.2.12
Date: Wed, 30 Apr 2025 07:27:42 +0000
Message-ID: <402986.patch.cb5d3b5cd5fe@nixpkgs.nixlore.dev>
In-Reply-To: <402986@nixpkgs.nixlore.dev>
References: <402986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402986/commits/cb5d3b5cd5fe5dc1d4faff6006a6ed09ebaa5364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeymarker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/honeymarker/package.nix b/pkgs/by-name/ho/honeymarker/package.nix
index b1538db6752a..24ee5c7b9519 100644
--- a/pkgs/by-name/ho/honeymarker/package.nix
+++ b/pkgs/by-name/ho/honeymarker/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule rec {
   pname = "honeymarker";
-  version = "0.2.1";
-  vendorHash = "sha256-ZuDobjC/nizZ7G0o/zVTQmDfDjcdBhfPcmkhgwFc7VU=";
+  version = "0.2.12";
+  vendorHash = "sha256-jtDjy8Y2S5/Ujtv+dtoRZ4SP66sSP7yer97fwdNZEpg=";
 
   src = fetchFromGitHub {
     owner = "honeycombio";
     repo = "honeymarker";
     rev = "v${version}";
-    hash = "sha256-tiwX94CRvXnUYpiux94XhOj2abn1Uc+wjcDOmw79ab4=";
+    hash = "sha256-28NCAtx3MHlwm44IUlI0DzUaycH9cPN8ZdEhhQtdciU=";
   };
 
   meta = with lib; {
