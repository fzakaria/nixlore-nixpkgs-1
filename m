From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: remove useless callPackage
Date: Thu, 19 Jun 2025 13:47:19 +0000
Message-ID: <417818.rc2157070660@nixpkgs.nixlore.dev>
In-Reply-To: <417818.patch.0139bf1f3d63@nixpkgs.nixlore.dev>
References: <417818@nixpkgs.nixlore.dev> <417818.patch.0139bf1f3d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818#discussion_r2157070660
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/hooks/default.nix b/pkgs/development/interpreters/octave/hooks/default.nix
> @@ -1,16 +1,10 @@
> [...]
> -rec {
> -  writeRequiredOctavePackagesHook = callPackage (
> -    { }:
> -    makeSetupHook {
> -      name = "write-required-octave-packages-hook";
> -    } ./write-required-octave-packages-hook.sh
> -  ) { };
> +{

why is this its own file 🙄
