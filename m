From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 08:25:15 +0000
Message-ID: <422670.rc2204196909@nixpkgs.nixlore.dev>
In-Reply-To: <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2204196909
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,50 @@
> [...]
> +    $out/bin/gibo version | grep -F "${finalAttrs.version}"
> +    runHook postInstallCheck
>    '';
> 
>    meta = {
>      homepage = "https://github.com/simonwhitaker/gibo";
> -    license = lib.licenses.publicDomain;
> +    license = lib.licenses.unlicense;

This seems to have been a mistake in the initial package creation, or the (very early) [change to unlicense](https://github.com/simonwhitaker/gibo/commit/6e69c15c811b0508979582d840aec4ed9abb39f8) was missed. But, please link to the actual license (https://github.com/simonwhitaker/gibo/blob/main/LICENSE) in your commit message changing it, makes researching/blaming this change later simpler.
