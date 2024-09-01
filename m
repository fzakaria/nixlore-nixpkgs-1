From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 01 Sep 2024 00:47:06 +0000
Message-ID: <338660.rc1739942372@nixpkgs.nixlore.dev>
In-Reply-To: <338660.patch.ad2f67bad6ab@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.patch.ad2f67bad6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1739942372
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14299,6 +14299,12 @@
> [...]
>      name = "Myrl Hex";
>    };
> +  mzabani = {
> +    email = "mzabani@gmail.com";
> +    github = "mzabani";
> +    githubId = 4662691;
> +    name = "Marcelo Zabani";
> +  };

please keep this as the first commit, separately:
`maintainers: add mzabani`
