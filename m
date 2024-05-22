From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.8.3 -> 4.10.1
Date: Wed, 22 May 2024 06:19:25 +0000
Message-ID: <313499.rc1609321489@nixpkgs.nixlore.dev>
In-Reply-To: <313499.patch.be1956753125@nixpkgs.nixlore.dev>
References: <313499@nixpkgs.nixlore.dev> <313499.patch.be1956753125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313499#discussion_r1609321489
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17079,6 +17079,12 @@
> [...]
>      name = "Tim Engler";
>    };
> +  redhawk = {
> +    email = "redhawk76767676@gmail.com";
> +    github = "Redhawk18";
> +    githubId = 77415970;
> +    name = "Redhawk";
> +  };

Should be in its own commit, being the very first of in this PR. Title "maintainers: Add redhawk as a maintainer".
