From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] granted: 0.36.2 -> 0.36.3
Date: Wed, 13 Nov 2024 02:19:22 +0000
Message-ID: <355574.patch.e4fb7a535f8a@nixpkgs.nixlore.dev>
In-Reply-To: <355574@nixpkgs.nixlore.dev>
References: <355574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355574/commits/e4fb7a535f8a8ae64340919a25262bf90fea97b7
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/common-fate/granted/compare/v0.36.2...v0.36.3
Changelog: https://github.com/common-fate/granted/releases/tag/v0.36.3
---
 pkgs/by-name/gr/granted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 39ab3b015746..b3f426155b1f 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "granted";
-  version = "0.36.2";
+  version = "0.36.3";
 
   src = fetchFromGitHub {
     owner = "common-fate";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-CcUyaGM7/WZwlzT2scywlobyfy5pOO5713ze8QD+Q6k=";
+    sha256 = "sha256-fLnrc+Aek2bFrJfCCwI9HRAocokb3IlGZbjYzur7LHk=";
   };
 
   vendorHash = "sha256-imArhe/TjrXv68ZF7moOcKjvxAvQzm7XfBkyWfwNJJs=";
