From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: 0.1.5 -> 0.1.6
Date: Sun, 07 Jul 2024 22:09:35 +0000
Message-ID: <322024.rc1667774709@nixpkgs.nixlore.dev>
In-Reply-To: <322024.patch.e170ba17d141@nixpkgs.nixlore.dev>
References: <322024@nixpkgs.nixlore.dev> <322024.patch.e170ba17d141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322024#discussion_r1667774709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cached-nix-shell/package.nix b/pkgs/by-name/ca/cached-nix-shell/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xzfc";
> +    repo = "cached-nix-shell";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-LI/hecqeRg3eCzU2bASJA8VoG4nvrSeHSeaGYn7M/UI=";
> +  };
> +
> +  cargoSha256 = "sha256-Jf0VRTGwdKxCwyb9hVKDQcdZsHHWaedrDbwq9MK1tn4=";

Use cargoHash
