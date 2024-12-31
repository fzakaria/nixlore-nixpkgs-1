From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Tue, 31 Dec 2024 08:50:20 +0000
Message-ID: <368980.rc1899992025@nixpkgs.nixlore.dev>
In-Reply-To: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1899992025
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  ldflags = [
> +    "-X=main.version=v${version}"
> +    "-X=main.commit=${commit}"
> +  ];
> +
> +  doCheck = false;

Add a comment explaining why
