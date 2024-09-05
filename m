From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Thu, 05 Sep 2024 14:57:51 +0000
Message-ID: <339616.rc1745710881@nixpkgs.nixlore.dev>
In-Reply-To: <339616.patch.c790be2e0ee4@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.patch.c790be2e0ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1745710881
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12087,6 +12087,12 @@
> [...]
>      name = "Laure Tavard";
>    };
> +  ltrump = {
> +    email = "ltrump@163.com";
> +    github = "L-Trump";
> +    githubId = 37738631;
> +    name = "Luo Chen";
> +  };

This should be in another commit: `maintainers: add ltrump` (make sure this commit is older than `easytier: init at 1.2.3`).
