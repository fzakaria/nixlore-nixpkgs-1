From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-kde-theme: update to 20220823-unstable-2023-07-15
Date: Wed, 09 Jul 2025 14:33:11 +0000
Message-ID: <423691.rc2195193756@nixpkgs.nixlore.dev>
In-Reply-To: <423691.rc2193988830@nixpkgs.nixlore.dev>
References: <423691@nixpkgs.nixlore.dev> <423691.rc2193988830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423691#discussion_r2195193756
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "materia-kde-theme";
> -  version = "20220714";
> +  version = "20220823+unstable-2023-07-15";

The “should” is there for cases where there is strong argument to use an entirely different format whatsoever, like if upstream has a clear convention for marking pre‐release versions that is widely understood throughout the ecosystem and using the previous version would cause unnecessary confusion. For example, we used GCC’s format for snapshot versions for this reason.

In this case there is no reason to deviate from convention, so please open an issue or PR to adjust the contributing documentation if you think there is a good reason for us to change it. Having clear written guidelines and following them rather than litigating them on every PR is an important part of how we can reduce nitpicking reviews. (A PR to make the distinction I outlined clearer in the docs would also be welcome – i.e. *may* use an upstream convention for pre‐releases if there is an unambiguous one and a clear motivation to do so, but otherwise *must* use the `-unstable-YYYY-MM-DD` format.)

Edit: sorry I wrote this before seeing two other replies appearing, I don’t mean to dogpile. (~~I disagree with @dramforever’s interpretation because I think that the `-unstable-` format is only useful if the version before it means something uniform, so~~ (Edit 2: uhh never mind) I’d also support a docs PR to make it clear how the guideline is meant to be parsed and that the intended exception to the “previous version number” part is only when there is no clear version that could be used at all.)
