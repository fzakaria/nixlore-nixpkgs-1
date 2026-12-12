From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.11.0 -> 5.12.0
Date: Sat, 12 Dec 2026 11:22:13 +0000
Message-ID: <601259.patch.69da90cc4760@nixpkgs.nixlore.dev>
In-Reply-To: <601259@nixpkgs.nixlore.dev>
References: <601259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601259/commits/69da90cc4760b51294cac6a3db66810b313c64c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index 02eb00a6926e..1f9a5d2f27b8 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.11.0";
+  version = "5.12.0";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2FvctUaXQ2azbI316GHsdIcpoCNHqZ/6j8K2bqZluhY=";
+    hash = "sha256-q7tMtDf/SbHXiU5LjBTBIPBmKxcHYZ/ZXM1knmBWmko=";
   };
 
-  vendorHash = "sha256-wY4FXdy8NHsz+og3VZcyWdD9KAm1/eULzTY0s1xg42w=";
+  vendorHash = "sha256-NMFfuvpaEFoOx16A7BCkhW0x9LKQx6BeSFOP997C9DY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
