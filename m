From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sat, 19 Oct 2024 16:21:42 +0000
Message-ID: <342365.rc1807409910@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807409910
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,268 @@
> [...]
> +  meta = with lib; {
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";
> +    homepage = "https://projectignis.github.io";
> +    changelog = "https://github.com/edo9300/edopro/releases";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [
> +      redhawk
> +      tlater

Fails to eval, the maintainer list entry doesn't exist yet.

```
nix-env failed:
error:
[...]
       error: undefined variable 'tlater'

       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/ed/edopro/package.nix:261:7:

          260|       redhawk
          261|       tlater
             |       ^
          262|     ];
```
