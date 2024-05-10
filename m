From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Fri, 10 May 2024 20:23:31 +0000
Message-ID: <310664.rc1597198069@nixpkgs.nixlore.dev>
In-Reply-To: <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597198069
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -32,67 +32,15 @@
> [...]
> -    hash = "sha256-I90poBeLSq1c8PXyjrx7/UcbfqFNnnNiXfJdWhLPGMc=";
> +    hash = "sha256-NP/p/eHbRjfdMwQBC9OAL01pmlHDiYq2OO2KgFWHero=";
>    };
>  
> -  patches = [
> -    # Pull missind SDL2_net dependency:
> -    #   https://github.com/dosbox-staging/dosbox-staging/pull/2358
> -    (fetchpatch {

Remove `fetchpatch` from the input set too.
