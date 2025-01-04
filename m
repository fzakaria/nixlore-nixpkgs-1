From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.7.0 -> 1.9.0
Date: Sat, 04 Jan 2025 11:37:50 +0000
Message-ID: <370820.r2530724913@nixpkgs.nixlore.dev>
In-Reply-To: <370820@nixpkgs.nixlore.dev>
References: <370820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370820#pullrequestreview-2530724913
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested updating a package with `--commit` flag, looks good!

generated commit
```diff
ps3-disc-dumper: 0.0.0 -> 4.2.5

Diff: https://github.com/13xforever/ps3-disc-dumper/compare/refs/tags/v0.0.0...v4.2.5

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index cdbc4709a6a3..0a30081d05fe 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "ps3-disc-dumper";
-  version = "0.0.0";
+  version = "4.2.5";
 
   src = fetchFromGitHub {
     owner = "13xforever";
     repo = "ps3-disc-dumper";
     tag = "v${version}";
-    hash = "sha256-0000000000000000000000000000000000000000000=";
+    hash = "sha256-ax2Q1VodzktXSdZBvO1fys+xigk/jzbMWHxqoLIKE7w=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
```
Fixes https://github.com/NixOS/nixpkgs/issues/367562

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
