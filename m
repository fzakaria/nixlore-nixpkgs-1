From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Tue, 30 Jan 2024 09:42:47 +0000
Message-ID: <278984.rc1470878534@nixpkgs.nixlore.dev>
In-Reply-To: <278984.patch.32abbb17cd1a@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.patch.32abbb17cd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1470878534
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2469,6 +2469,12 @@
> [...]
>      name = "Timo Triebensky";
>    };
> +  birkb = {
> +    email = "birk@batchworks.de";
> +    github = "birkb";
> +    githubId = 10164833;
> +    name = "Birk Bohne";
> +  };

please split this into it's own commit called `maintainers: add birkb`
