From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longhornctl: init at 1.7.2
Date: Thu, 21 Nov 2024 17:50:21 +0000
Message-ID: <357935.rc1852604793@nixpkgs.nixlore.dev>
In-Reply-To: <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
References: <357935@nixpkgs.nixlore.dev> <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357935#discussion_r1852604793
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16267,6 +16267,12 @@
> [...]
>      name = "Dakota";
>    };
> +  ohmymndy = {
> +    email = "mandyschoep@gmail.com";
> +    github = "OhMyMndy";
> +    githubId = 227771;
> +    name = "Mandy Schoep";
> +  };

This should be in a separate commit titled `maintainers: add ohmymndy`, before the main commit
