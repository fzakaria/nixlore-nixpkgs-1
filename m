From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: remove patch from go-task build file
Date: Thu, 10 Oct 2024 14:23:23 +0000
Message-ID: <347731.rc1795553671@nixpkgs.nixlore.dev>
In-Reply-To: <347731.patch.43505186a4f9@nixpkgs.nixlore.dev>
References: <347731@nixpkgs.nixlore.dev> <347731.patch.43505186a4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347731#discussion_r1795553671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -20,16 +20,6 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-P9J69WJ2C2xgdU9xydiaY8iSKB7ZfexLNYi7dyHDTIk=";
>  
> -  patches = [
> -    # fix version resolution when passed in though ldflags
> -    # remove on next release
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
