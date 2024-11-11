From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Mon, 11 Nov 2024 11:21:29 +0000
Message-ID: <341808.rc1836517013@nixpkgs.nixlore.dev>
In-Reply-To: <341808.r2427032473@nixpkgs.nixlore.dev>
References: <341808@nixpkgs.nixlore.dev> <341808.r2427032473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341808#discussion_r1836517013
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsc-safenet/package.nix b/pkgs/by-name/pc/pcsc-safenet/package.nix
> @@ -4,23 +4,20 @@
> [...]
> -  src =
> -    let
> -      versionWithUnderscores = builtins.replaceStrings ["."] ["_"] version;
> -    in fetchzip {
> -      url = "https://www.digicert.com/StaticFiles/SAC_${versionWithUnderscores}_GA_Build.zip";
> -      hash = "sha256-7XWj3T9/KnmgQ05urOJV6dqgkAS/A2G7efnqjQO2ing=";
> +  src = fetchzip {
> +      url = "https://www.globalsign.com/en/safenet-drivers/USB/10.8/GlobalSign-SAC-Ubuntu-2204.zip";

This URL does not include the full version. Therefore it is most likely not suitable.
