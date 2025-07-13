From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_lux-cli_0.3.14=E2=86=92_0.4.0?=
Date: Sun, 13 Jul 2025 15:01:04 +0000
Message-ID: <406049.c3067098143@nixpkgs.nixlore.dev>
In-Reply-To: <406049@nixpkgs.nixlore.dev>
References: <406049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406049#issuecomment-3067098143
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now can we update to latest 0.8.3?

```diff
--- old/pkgs/by-name/lu/lux-cli/package.nix
+++ new/pkgs/by-name/lu/lux-cli/package.nix
@@ -17,18 +17,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";

-  version = "0.8.3";
+  version = "0.7.4";

   src = fetchFromGitHub {
     owner = "nvim-neorocks";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xZlja1bqIeCbWX6kD5KMJr2iothtbza/g2Oflh+6YbA=";
+    hash = "sha256-m8GSs2gBw+WzDOBciOQHi7n4923XCd7z1TbfTnfJzUA=";
   };

   buildAndTestSubdir = "lux-cli";
   useFetchCargoVendor = true;
-  cargoHash = "sha256-GGtruyl7n7zjrRNuqFVZenP70c0HCAqm++YRnOOQPPc=";
+  cargoHash = "sha256-7q5NqAmsHcZEwDAeNRZLiQIKzFsx6BsWAgsv2s2dmRI=";

   nativeInstallCheckInputs = [
     versionCheckHook
```
