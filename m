From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2024 07:03:03 +0000
Message-ID: <358086.rc1855380531@nixpkgs.nixlore.dev>
In-Reply-To: <358086.patch.33e9c10983c1@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev> <358086.patch.33e9c10983c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#discussion_r1855380531
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -21,14 +21,12 @@ lib.makeExtensible (self: {
>  
>    beets-stable = callPackage ./common.nix rec {
>      inherit python3Packages;
> -    # NOTE: ./builtin-plugins.nix and ./common.nix can have some conditionals
> -    # be removed when stable version updates

I think that this change can too be detached from the update commit.
