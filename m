From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Mon, 05 Feb 2024 08:05:53 +0000
Message-ID: <286380.rc1477794291@nixpkgs.nixlore.dev>
In-Reply-To: <286380.rc1477722745@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.rc1477722745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1477794291
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -56,4 +69,4 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = platforms.all;
>      sourceProvenance = [ sourceTypes.binaryBytecode ];
>    };
> -})
> +}

There's no need of `finalAttrs` anymore/yet, so this won't be required.
