From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vlang: 2023.42 -> 2023.44
Date: Mon, 06 Nov 2023 14:38:32 +0000
Message-ID: <265516.rc1383441566@nixpkgs.nixlore.dev>
In-Reply-To: <265516.patch.1bce16d06e9e@nixpkgs.nixlore.dev>
References: <265516@nixpkgs.nixlore.dev> <265516.patch.1bce16d06e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265516#discussion_r1383441566
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4221,6 +4221,12 @@
> [...]
>      name = "Duarte David";
>    };
> +  delta231 = {
> +    email = "swstkbaranwal@gmail.com";
> +    github = "Delta456";
> +    githubId = 28479139;
> +    name = "Swastik Baranwal";
> +  };

Sorry, this change should go to `maintainers: add delta231` instead of `vlang: 2023.42 -> 2023.44`.
