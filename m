From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbglib: init at 0.3.0
Date: Fri, 22 Mar 2024 01:38:50 +0000
Message-ID: <297892.rc1534935192@nixpkgs.nixlore.dev>
In-Reply-To: <297892.patch.bd97b684b6ca@nixpkgs.nixlore.dev>
References: <297892@nixpkgs.nixlore.dev> <297892.patch.bd97b684b6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297892#discussion_r1534935192
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9027,6 +9027,12 @@
> [...]
>      name = "Jethro Kuan";
>    };
> +  jetpackjackson = {
> +    email = "baileyannew@tutanota.com";
> +    github = "JetpackJackson";
> +    githubId = 88674707;
> +    name = "Bailey Watkins";
> +  };

normally, adding to the maintainers list warrants a separate initial commit (with the message `maintainers: add jetpackjackson`).
