From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bagr: init at 0.3.0
Date: Thu, 12 Jun 2025 13:25:53 +0000
Message-ID: <414033.rc2142736429@nixpkgs.nixlore.dev>
In-Reply-To: <414033.rc2127962106@nixpkgs.nixlore.dev>
References: <414033@nixpkgs.nixlore.dev> <414033.rc2127962106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414033#discussion_r2142736429
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bagr/package.nix b/pkgs/by-name/ba/bagr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "pwinckles";
> +    repo = "bagr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tvo9/ywPhYgqj4i+o6lYOmrVnLcyciM7HPdT2dKerO8=";
> +  };
> +
> +  cargoHash = "sha256-r4tgDPyLxTjq/sxNLvlX/2MePUfOwNgranQSSbgDtu0=";
> +

Thanks for adding it! :+1: https://github.com/NixOS/nixpkgs/compare/185b7c7d3c6bc139d89da472b9820dc088afc80a..d9cfcb047384d93bf285cb4dd9d111b5b7a29ee3
