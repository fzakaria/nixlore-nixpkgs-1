From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyperf: 2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 16:20:09 +0000
Message-ID: <267236.rc1391344580@nixpkgs.nixlore.dev>
In-Reply-To: <267236.patch.c299a4fa6fd0@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev> <267236.patch.c299a4fa6fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236#discussion_r1391344580
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11719,6 +11719,12 @@
> [...]
>      githubId = 978196;
>      name = "Michaël Faille";
> +  };
> +    mikecm = {
> +    email = "mikecmcleod@gmail.com";
> +    github = "MaxwellDupre";
> +    githubId = 14096356;
> +    name = "Michael McLeod";

Could you please split this change to the separate commit, `maintainers: add mikecm`?
Also, it should be sorted by alphabetical order.
