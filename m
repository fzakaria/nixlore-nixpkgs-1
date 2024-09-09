From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Mon, 09 Sep 2024 09:23:11 +0000
Message-ID: <340606.rc1749909849@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1749582310@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1749582310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1749909849
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.9.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ben9986/krohnkite/releases/download/${finalAttrs.version}/krohnkite-${finalAttrs.version}.kwinscript";
> +    hash = "sha256-znXU3dDwR8CNAeZy0TJDk1R/qkUvhilmsLU11Y8kQOE=";
> +  };
> +
> +  phases = [ "installPhase" ];

Without this it tries to unpack the `.kwinscript` file and fails, what would be the correct way to do it? thanks
