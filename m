From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Thu, 13 Feb 2025 21:36:41 +0000
Message-ID: <381264.rc1955247341@nixpkgs.nixlore.dev>
In-Reply-To: <381264.rc1951591915@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.rc1951591915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1955247341
X-GitHub-Login: wolfgangwalther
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

While I was right that the original issue was resolved.. of course there were new bounds that need to be bumped by now. So brought back the jailbreak here: #381864.
