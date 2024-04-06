From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_zen.kvdo: 8.2.1.6 -> 8.2.3.3
Date: Sat, 06 Apr 2024 01:22:34 +0000
Message-ID: <291070.c2040843605@nixpkgs.nixlore.dev>
In-Reply-To: <291070@nixpkgs.nixlore.dev>
References: <291070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291070#issuecomment-2040843605
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ```diff
diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
index e2390b68a5ca..99601c750be1 100644
--- a/pkgs/os-specific/linux/kvdo/default.nix
+++ b/pkgs/os-specific/linux/kvdo/default.nix
@@ -4,6 +4,7 @@ stdenv.mkDerivation rec {
   inherit (vdo);
   pname = "kvdo";
   version = "8.2.1.6"; # bump this version with vdo
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "dm-vdo";

```
The bot will resubmit PRs if they are closed, can disable updates either here with this line or it can be added to the skiplist in the nixpkgs-update repo.
