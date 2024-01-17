From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 14:47:27 +0000
Message-ID: <276866.rc1455759052@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453617872@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453617872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455759052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +
> +          if [ "$1" != "bupstash" ]; then
> +            exit 1;
> +          fi
> +
> +          exec "$@"
> +        ''}"
> +      '';

Yeah, my expectations would be that I have per machine repositories, and I think putting various things into that should work. Untested claim.
