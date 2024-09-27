From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed-vr: 9.10 -> 10.5.0
Date: Fri, 27 Sep 2024 12:30:21 +0000
Message-ID: <343321.r2333605247@nixpkgs.nixlore.dev>
In-Reply-To: <343321@nixpkgs.nixlore.dev>
References: <343321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343321#pullrequestreview-2333605247
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index 05388650f0f0..fb55edb44f76 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "immersed-vr";
-  version = "9.10";
+  version = "10.5.0";

   sources = rec {
     x86_64-linux = {
```
