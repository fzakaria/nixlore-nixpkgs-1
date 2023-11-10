From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Fri, 10 Nov 2023 18:24:01 +0000
Message-ID: <266526.rc1389736391@nixpkgs.nixlore.dev>
In-Reply-To: <266526.patch.cdc1387527b9@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.patch.cdc1387527b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1389736391
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -601,6 +601,12 @@
> [...]
>      name = "Andreas Schrägle";
>    };
> +  ajwhouse = {
> +    email = "hi@adamhouse.net";
> +    github = "ajwhouse";
> +    githubId = 56616368;
> +    name = "Adam House";
> +  };

Adding yourself to maintainers needs to be a separate commit; `maintainers: add ajwhouse`
