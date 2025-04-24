From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] haskellPackages.brillo-{examples,juicy}: add missing jailbreaks
Date: Thu, 24 Apr 2025 19:01:29 +0000
Message-ID: <401526.patch.ed77f5914ce0@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/ed77f5914ce004d631c3f0f4aaa2b847ed4f46e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 192ea2ff65d4..f17fd3cd1cfb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3098,6 +3098,12 @@ self: super:
   brillo-rendering = lib.warnIf (
     super.brillo-rendering.version != "1.13.3"
   ) "haskellPackages.brillo-rendering override can be dropped" doJailbreak super.brillo-rendering;
+  brillo-examples = lib.warnIf (
+    super.brillo-examples.version != "1.13.3"
+  ) "haskellPackages.brillo-examples override can be dropped" doJailbreak super.brillo-examples;
+  brillo-juicy = lib.warnIf (
+    super.brillo-juicy.version != "0.2.4"
+  ) "haskellPackages.brillo-juicy override can be dropped" doJailbreak super.brillo-juicy;
   brillo = lib.warnIf (
     super.brillo.version != "1.13.3"
   ) "haskellPackages.brillo override can be dropped" doJailbreak super.brillo;
