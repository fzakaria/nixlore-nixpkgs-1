From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Thu, 29 May 2025 11:49:45 +0000
Message-ID: <397211.rc2113789412@nixpkgs.nixlore.dev>
In-Reply-To: <397211.rc2112544677@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev> <397211.rc2112544677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#discussion_r2113789412
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
> @@ -55,118 +60,169 @@ let
> [...]
> +      gzip # gunzip
> +      makeWrapper
> +      rsync
> +      xar
> +    ];
>  
> -      # Link executables into /bin/
> +    unpackPhase = ''

ok, respinning
