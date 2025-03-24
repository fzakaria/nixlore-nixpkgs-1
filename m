From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] paretosecurity: 0.0.87 -> 0.0.88
Date: Mon, 24 Mar 2025 14:26:13 +0000
Message-ID: <392722.patch.792718e9a5a0@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/792718e9a5a061e5d5699580ab44fedd28e5282d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have been fixed to no longer do network access.

(cherry picked from commit 1f125409e26f9c852699457ab96bb233f0fb923c)
---
 pkgs/by-name/pa/paretosecurity/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index 34d5ad430a38..6a128e775047 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -9,18 +9,15 @@
 
 buildGoModule rec {
   pname = "paretosecurity";
-  version = "0.0.87";
+  version = "0.0.88";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
     repo = "agent";
     rev = version;
-    hash = "sha256-SgMALLuGq4HGj5eo7JdvtcWOEGuUoLyC3pgamB1WBzI=";
+    hash = "sha256-UVnZhkajrc9q6AZvIU7oi931ugxkiVSPk1NugAERnek=";
   };
 
-  # tests do network access, fix pending
-  doCheck = false;
-
   vendorHash = "sha256-HReQu23sHLaxc5N8h2vYv64ruJPmY4HM9whAEKV+3Eo=";
   proxyVendor = true;
 
