From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-exchange,taler-merchant: fix description
Date: Thu, 28 Nov 2024 14:37:35 +0000
Message-ID: <359858.rc1862309470@nixpkgs.nixlore.dev>
In-Reply-To: <359858.patch.9bdf42fec35d@nixpkgs.nixlore.dev>
References: <359858@nixpkgs.nixlore.dev> <359858.patch.9bdf42fec35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359858#discussion_r1862309470
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
> @@ -80,7 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
>    checkTarget = "check";
>  
>    meta = {
> -    description = ''
> +    description = "The GNU Taler merchant backend";

Same suggestion:

```suggestion
    description = "Merchant backend for the GNU Taler electronic payment system";
```
