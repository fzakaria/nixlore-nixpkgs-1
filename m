From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktx-tools: init at 4.3.2
Date: Sun, 12 Nov 2023 13:54:22 +0000
Message-ID: <267009.rc1390416446@nixpkgs.nixlore.dev>
In-Reply-To: <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
References: <267009@nixpkgs.nixlore.dev> <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267009#discussion_r1390416446
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2468,6 +2468,12 @@
> [...]
>      name = "Brian Jones";
>    };
> +  bonsairobo = {
> +    name = "Duncan Fairbanks";
> +    email = "duncanfairbanks6@gmail.com";
> +    github = "bonsairobo";
> +    githubId = 3229981;
> +  };

Adding yourself to maintainers needs to be a separate commit: `maintainers: add bonsairobo`
