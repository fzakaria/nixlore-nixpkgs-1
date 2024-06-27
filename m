From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprnotify: init at 0.7.0
Date: Thu, 27 Jun 2024 17:28:34 +0000
Message-ID: <322883.rc1657525996@nixpkgs.nixlore.dev>
In-Reply-To: <322883.patch.62b78231cca2@nixpkgs.nixlore.dev>
References: <322883@nixpkgs.nixlore.dev> <322883.patch.62b78231cca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322883#discussion_r1657525996
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "codelif";
> +    repo = "hyprnotify";
> +    rev = "v${version}";
> +    hash = "sha256-dL+W+iMwRNw9042bs2XUFPMCCqIvDENXOMzhcLh+RL4=";
> +  };
> +
> +  nativeBuildInputs = with pkgs; [ pkg-config ];
> +  buildInputs = with pkgs; [ alsa-lib ];

```suggestion
  buildInputs = with pkgs; [ alsa-lib ];

```
