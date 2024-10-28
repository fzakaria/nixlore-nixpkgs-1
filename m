From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeda2kicad: init at 0.8.0
Date: Mon, 28 Oct 2024 15:33:44 +0000
Message-ID: <349429.rc1819287669@nixpkgs.nixlore.dev>
In-Reply-To: <349429.patch.87da7424c4ba@nixpkgs.nixlore.dev>
References: <349429@nixpkgs.nixlore.dev> <349429.patch.87da7424c4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349429#discussion_r1819287669
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3816,6 +3816,13 @@
> [...]
>    };
> +  ChocolateLoverRaj = {
> +    email = "paranjperajas@gmail.com";
> +    github = "ChocolateLoverRaj";
> +    githubId = 52586855;
> +    matrix = "@chocolateloverraj:matrix.org";
> +    name = "Rajas Paranjpe";
> +  };

Please put this into a separate commit before your main commit with the commit message `maintainers: add ChocolateLoverRaj`
