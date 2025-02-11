From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 21:53:04 +0000
Message-ID: <381264.rc1951661682@nixpkgs.nixlore.dev>
In-Reply-To: <381264.rc1951583888@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.rc1951583888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951661682
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1992,8 +1992,7 @@ self: super: {
>    # https://github.com/obsidiansystems/database-id/issues/1
>    database-id-class = doJailbreak super.database-id-class;
>  
> -  # https://github.com/softwarefactory-project/matrix-client-haskell/issues/36
> -  # Restrictive bounds on aeson
> +  # 2025-02-11: Restrictive bounds on base64

I dropped the jailbreak, leaving `matrix-client` broken, but instead of the build failure with the early bounds error.
