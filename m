From: "Haseeb Majid" <haseeb.majid@imaginecurve.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optinix: 0.1.1 -> 0.1.3
Date: Mon, 29 Jul 2024 22:07:59 +0000
Message-ID: <330945.patch.4862c55dff53@nixpkgs.nixlore.dev>
In-Reply-To: <330945@nixpkgs.nixlore.dev>
References: <330945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330945/commits/4862c55dff53ea6c6de60f072268d624eb836a30
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optinix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
index 18d21f17724b..d45a5ef7790e 100644
--- a/pkgs/by-name/op/optinix/package.nix
+++ b/pkgs/by-name/op/optinix/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule rec {
   pname = "optinix";
-  version = "0.1.1";
+  version = "0.1.3";
 
   src = fetchFromGitLab {
     owner = "hmajid2301";
     repo = "optinix";
     rev = "v${version}";
-    hash = "sha256-bRHesc03jExIL29BCP93cMbx+BOT4sHCu58JjpmRaeA=";
+    hash = "sha256-Y+TCMKLLBcpGgbQbwt/F9PhcDoG9B156hHM9teD+vFA=";
   };
 
-  vendorHash = "sha256-uSFEhRWvJ83RGpekPJL9MOYJy2NfgVdZxuaNUMq3VaE=";
+  vendorHash = "sha256-kwAmp3pP2oEETztJ28fW1H6cMp0mCBiunVy41I8aeEk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
