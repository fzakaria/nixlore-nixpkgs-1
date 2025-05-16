From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 15:12:07 +0000
Message-ID: <406725.rc2093239999@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2093239999
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    "-X main.Salt=development"
> +    "-X main.Hash=${src.rev}"
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    echo "Building nordvpn CLI..."

I understand that these `echo` might be useful during the making of this derivation, but I believe they should be all removed.
