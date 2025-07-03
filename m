From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ente-auth: init
Date: Thu, 03 Jul 2025 06:09:34 +0000
Message-ID: <421940.rc2181936124@nixpkgs.nixlore.dev>
In-Reply-To: <421940.r2981852391@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev> <421940.r2981852391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940#discussion_r2181936124
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27684,6 +27684,12 @@
> [...]
>      githubId = 102890144;
>    };
> +  yiyu = {
> +    email = "yiyuzhou19@gmail.com";
> +    name = "Yiyu Zhou";
> +    github = "yzhou216";
> +    githubId = 50000936;
> +  };

An obligatory one: maintainers should be added in a separate commit (within the same PR) before the added contents
