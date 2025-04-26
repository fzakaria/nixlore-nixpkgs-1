From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] analyzeMFT: init at 3.0.7.1
Date: Sat, 26 Apr 2025 04:03:21 +0000
Message-ID: <401893.rc2061148559@nixpkgs.nixlore.dev>
In-Reply-To: <401893.r2795727533@nixpkgs.nixlore.dev>
References: <401893@nixpkgs.nixlore.dev> <401893.r2795727533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401893#discussion_r2061148559
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15848,6 +15848,12 @@
> [...]
>      name = "Michaël Faille";
>    };
> +  mikehorn = {
> +    email = "mikehornproton@proton.me";
> +    github = "MikeHorn-git";
> +    githubId = 123373126;
> +    name = "Mike Horn";
> +  };

please move this to a separate commit
