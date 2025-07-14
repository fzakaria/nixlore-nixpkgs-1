From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 14:38:04 +0000
Message-ID: <422670.rc2205110244@nixpkgs.nixlore.dev>
In-Reply-To: <422670.rc2204196909@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.rc2204196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2205110244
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

then again there is also internet archives and stuff. The important part is to have a link to where the license was at the time, for anyone doing code archaeology. And admittedly this is on the nitpicky side, i just believe it is a good idea to document the legal stuff thoroughly.
