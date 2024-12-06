From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Fri, 06 Dec 2024 22:13:04 +0000
Message-ID: <362297.rc1874052831@nixpkgs.nixlore.dev>
In-Reply-To: <362297.patch.e66ffe99bc63@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.patch.e66ffe99bc63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874052831
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16488,6 +16488,12 @@
> [...]
>      name = "Michael Reilly";
>    };
> +  onahp = {
> +    name = "Setephano Noovao";
> +    email = "onahp@pm.me";
> +    github = "onahp";
> +    githubId = 54986259;
> +  };

Please move this to a separate commit preceding the main one, titled `maintainers: add onahp`
