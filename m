From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: clean up file names
Date: Thu, 26 Feb 2026 17:01:21 +0000
Message-ID: <290000.rc2860203430@nixpkgs.nixlore.dev>
In-Reply-To: <290000.rc2836267287@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev> <290000.rc2836267287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000#discussion_r2860203430
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
> @@ -71,7 +72,10 @@ stdenvNoCC.mkDerivation rec {
>            fi
>          done
>        ''
> -  );
> +  )
> +  + ''
> +    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/noto/*

Yeah, sure, wrote this ages ago, not sure if I had a specific reason or not.
