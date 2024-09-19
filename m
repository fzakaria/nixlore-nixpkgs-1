From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] kdePackages.kaccounts-integration: add signon-ui to buildInputs
Date: Thu, 19 Sep 2024 13:10:22 +0000
Message-ID: <343023.patch.39c8fd70023c@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/39c8fd70023c39b5e138acc9a298f0121ce77a3c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kaccounts-integration/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/kaccounts-integration/default.nix b/pkgs/kde/gear/kaccounts-integration/default.nix
index 1b927d3e01ef..2bf761ec7a6b 100644
--- a/pkgs/kde/gear/kaccounts-integration/default.nix
+++ b/pkgs/kde/gear/kaccounts-integration/default.nix
@@ -1,9 +1,11 @@
 {
   mkKdeDerivation,
   intltool,
+  signon-ui,
 }:
 mkKdeDerivation {
   pname = "kaccounts-integration";
 
   propagatedNativeBuildInputs = [intltool];
+  extraBuildInputs = [signon-ui];
 }
