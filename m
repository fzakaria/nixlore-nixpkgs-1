From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcticons-sans: init at 0.580
Date: Sat, 24 Feb 2024 13:55:00 +0000
Message-ID: <278709.rc1501477979@nixpkgs.nixlore.dev>
In-Reply-To: <278709.patch.10c04c879622@nixpkgs.nixlore.dev>
References: <278709@nixpkgs.nixlore.dev> <278709.patch.10c04c879622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278709#discussion_r1501477979
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1743,6 +1743,12 @@
> [...]
>      name = "Ashvith Shetty";
>    };
> +  asininemonkey = {
> +    email = "nixpkgs@asininemonkey.com";
> +    github = "asininemonkey";
> +    githubId = 65740649;
> +    name = "Jose Cardoso";
> +  };

this should be its own commit called: `maintainers: add asininemonkey`
