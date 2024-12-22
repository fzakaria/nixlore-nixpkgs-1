From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sun, 22 Dec 2024 20:28:39 +0000
Message-ID: <367042.rc1895048418@nixpkgs.nixlore.dev>
In-Reply-To: <367042.patch.5c64b8de060a@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.patch.5c64b8de060a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1895048418
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9699,6 +9699,12 @@
> [...]
>      name = "Yingchi Long";
>    };
> +  IncredibleLaser = {
> +    github = "IncredibleLaser";
> +    githubId = 45564436;
> +    matrix = "@incrediblelaser:tchncs.de";
> +    name = "Gereon Schomber";
> +  };

Should be split in a different commit: `maintainers: add IncredibleLaser`.
