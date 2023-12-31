From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Sun, 31 Dec 2023 13:27:33 +0000
Message-ID: <274212.rc1438884106@nixpkgs.nixlore.dev>
In-Reply-To: <274212.patch.852831a9cd67@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev> <274212.patch.852831a9cd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#discussion_r1438884106
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9214,6 +9214,12 @@
> [...]
>      name = "Julien Urraca";
>    };
> +  justanotherariel = {
> +    email = "ariel@ebersberger.io";
> +    github = "justanotherariel";
> +    githubId = 31776703;
> +    name = "Ariel Ebersberger";
> +  };

I think I missed this the first time around, but this should go into it's own commit called: `maintainers: add justanotherariel`
