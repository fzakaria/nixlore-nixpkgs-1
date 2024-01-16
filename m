From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix darwin builds
Date: Tue, 16 Jan 2024 00:15:38 +0000
Message-ID: <280825.rc1452815551@nixpkgs.nixlore.dev>
In-Reply-To: <280825.patch.529c8626618a@nixpkgs.nixlore.dev>
References: <280825@nixpkgs.nixlore.dev> <280825.patch.529c8626618a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280825#discussion_r1452815551
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11603,6 +11603,12 @@
>      githubId = 279868;
>      name = "Matti Kariluoma";
>    };
> +  mattpolzin = {
> +    email = "matt.polzin@gmail.com";
> +    github = "mattpolzin";
> +    githubId = 2075353;

Checked that https://api.github.com/users/mattpolzin matches
