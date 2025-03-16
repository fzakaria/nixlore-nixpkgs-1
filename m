From: "Reputable2722" <153411261+Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quicktemplate: 1.7.0 -> 1.8.0
Date: Sun, 16 Mar 2025 10:21:09 +0000
Message-ID: <390346.patch.bf0e7421cd7b@nixpkgs.nixlore.dev>
In-Reply-To: <390346@nixpkgs.nixlore.dev>
References: <390346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390346/commits/bf0e7421cd7b8831a49dac1e6eb5d5c075e03895
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Reputable2722 <153411261+Reputable2772@users.noreply.github.com>
---
 pkgs/by-name/qu/quicktemplate/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quicktemplate/package.nix b/pkgs/by-name/qu/quicktemplate/package.nix
index 37e6b1e92ecf..6f6afe08d811 100644
--- a/pkgs/by-name/qu/quicktemplate/package.nix
+++ b/pkgs/by-name/qu/quicktemplate/package.nix
@@ -3,16 +3,15 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-
 buildGoModule rec {
   pname = "quicktemplate";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "valyala";
     repo = "quicktemplate";
     rev = "v${version}";
-    sha256 = "0xzsvhpllmzmyfg8sj1dpp02826j1plmyrdvqbwryzhf2ci33nqr";
+    sha256 = "cra3LZ3Yq0KNQErQ2q0bVSy7rOLKdSkIryIgQsNRBHw=";
   };
 
   vendorHash = null;
