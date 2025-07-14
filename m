From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 14:35:15 +0000
Message-ID: <422670.rc2205104056@nixpkgs.nixlore.dev>
In-Reply-To: <422670.rc2204196909@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.rc2204196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2205104056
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

fair call, probably makes sense to put the 3.0.14 tagged url in the commit message so the backlink doesn't break when its changed again.
