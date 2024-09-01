From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxgw-fusionkai: init at 24.134
Date: Sun, 01 Sep 2024 16:20:28 +0000
Message-ID: <335959.rc1740156815@nixpkgs.nixlore.dev>
In-Reply-To: <335959.patch.4491d94ddd5a@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev> <335959.patch.4491d94ddd5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959#discussion_r1740156815
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8200,6 +8200,11 @@
>      githubId = 2405974;
>      name = "Sébastian Méric de Bellefon";
>    };
> +  hellodword = {
> +    github = "hellodword";
> +    githubId = 46193371;
> +    name = "hellodword";
> +  };

Please split the maintainer addition to its own commit, `maintainers: add hellodword`
