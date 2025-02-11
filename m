From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 20:57:48 +0000
Message-ID: <381264.rc1951591915@nixpkgs.nixlore.dev>
In-Reply-To: <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951591915
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1461,8 +1461,6 @@ self: super: {
>  
>    # Chart-tests needs and compiles some modules from Chart itself
>    Chart-tests = overrideCabal (old: {
> -    # https://github.com/timbod7/haskell-chart/issues/233
> -    jailbreak = true;

impossible to test at the moment thanks to gtk…
