From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nezha-agent: 0.20.2 -> 0.20.3
Date: Mon, 28 Oct 2024 17:35:44 +0000
Message-ID: <351945.patch.4c6a66b84eda@nixpkgs.nixlore.dev>
In-Reply-To: <351945@nixpkgs.nixlore.dev>
References: <351945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351945/commits/4c6a66b84edacd4e3ca2894f24555edf9f34455e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha-agent/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index 9dbdb0848eef..750e1ecdaf2f 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -3,19 +3,17 @@
   buildGoModule,
   stdenv,
   fetchFromGitHub,
-  nezha-agent,
   versionCheckHook,
-  testers,
 }:
 buildGoModule rec {
   pname = "nezha-agent";
-  version = "0.20.2";
+  version = "0.20.3";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BM3FhCf9zfccC2xC/Fhz2/andZmPYsJojMRUA3M9NOQ=";
+    hash = "sha256-cLLiJbAr7TxVUNV31Y9TG8ZL4uqBCOnrOr1FM4+1U5c=";
   };
 
   vendorHash = "sha256-q6/265vVg6jCnDvs825nni8QFHkJpQz4xxC9MlJH2do=";
