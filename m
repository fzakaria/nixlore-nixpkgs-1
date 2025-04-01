From: "kiria-moe" <aegisa7280@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trojan-go: chore
Date: Tue, 01 Apr 2025 10:46:21 +0000
Message-ID: <395140.patch.2694e87a3a61@nixpkgs.nixlore.dev>
In-Reply-To: <395140@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140/commits/2694e87a3a61cc796d0af6d2af555062f698b511
X-GitHub-Login: kiria-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the version and commit id.
---
 pkgs/by-name/tr/trojan-go/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
index 7d75473ce924..7724ca0924a6 100644
--- a/pkgs/by-name/tr/trojan-go/package.nix
+++ b/pkgs/by-name/tr/trojan-go/package.nix
@@ -19,6 +19,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
 
+  ldflags = [
+    "-X github.com/p4gefau1t/trojan-go/constant.Version=v${version}"
+    "-X github.com/p4gefau1t/trojan-go/constant.Commit=v${version}"
+  ];
+
   tags = [
     "api"
     "client"
