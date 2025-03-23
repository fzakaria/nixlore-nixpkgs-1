From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Sun, 23 Mar 2025 15:52:09 +0000
Message-ID: <380960.rc2009150957@nixpkgs.nixlore.dev>
In-Reply-To: <380960.patch.a95cb00e1a64@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev> <380960.patch.a95cb00e1a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960#discussion_r2009150957
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -74,10 +70,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    meta = {
> -    description = "Cool new OpenPGP implementation";
> +    description = "A command line application exposing a useful set of OpenPGP functionality for common tasks.";
>      homepage = "https://sequoia-pgp.org/";
>      changelog = "https://gitlab.com/sequoia-pgp/sequoia-sq/-/blob/v${version}/NEWS";
> -    license = lib.licenses.gpl2Plus;
> +    license = lib.licenses.gpl2Only;

Did they change license from Plus to Only?

https://gitlab.com/sequoia-pgp/sequoia-sq/-/commit/dcea72208a095fd7b99faf365a3e55e2b68f72cf
