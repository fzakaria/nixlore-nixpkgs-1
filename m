From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kapidox: mark broken
Date: Fri, 13 Jun 2025 15:27:22 +0000
Message-ID: <416479.patch.069f93052498@nixpkgs.nixlore.dev>
In-Reply-To: <416479@nixpkgs.nixlore.dev>
References: <416479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416479/commits/069f930524982964ce8d43e6e8f8a8cae9344227
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't actually do anything and was only working because of the hook.
---
 pkgs/kde/frameworks/kapidox/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/frameworks/kapidox/default.nix b/pkgs/kde/frameworks/kapidox/default.nix
index 8a79a0dde1fc..67f0842a7648 100644
--- a/pkgs/kde/frameworks/kapidox/default.nix
+++ b/pkgs/kde/frameworks/kapidox/default.nix
@@ -1,4 +1,7 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kapidox";
+
+  # doesn't actually install anything - good thing it's unused
+  meta.broken = true;
 }
