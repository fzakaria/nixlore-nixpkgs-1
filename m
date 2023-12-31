From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Sun, 31 Dec 2023 11:48:58 +0000
Message-ID: <277367.rc1438870746@nixpkgs.nixlore.dev>
In-Reply-To: <277367.patch.fdce1bcd0919@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev> <277367.patch.fdce1bcd0919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#discussion_r1438870746
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13246,6 +13246,13 @@
> [...]
>    };
> +  niklaskorz = {
> +    name = "Niklas Korz";
> +    email = "niklas@niklaskorz.de";
> +    matrix = "@niklaskorz:korz.dev";
> +    github = "niklaskorz";
> +    githubId = 590517;
> +  };

this should be it's own commit called: `maintainers: add niklaskorz`
