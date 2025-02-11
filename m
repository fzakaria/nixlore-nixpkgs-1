From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 21:51:39 +0000
Message-ID: <381264.rc1951660212@nixpkgs.nixlore.dev>
In-Reply-To: <381264.rc1951591915@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.rc1951591915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951660212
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

I like our chances on this one, when looking at the issue, when it was closed, when the last release on hackage was made etc.

I still don't understand how those 3 slipped through, though, because I **did** build everything.
