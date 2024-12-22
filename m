From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] komga: 1.15.0 -> 1.15.1
Date: Sun, 22 Dec 2024 20:12:30 +0000
Message-ID: <367281.rc1895044451@nixpkgs.nixlore.dev>
In-Reply-To: <367281.patch.df9822a7b119@nixpkgs.nixlore.dev>
References: <367281@nixpkgs.nixlore.dev> <367281.patch.df9822a7b119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367281#discussion_r1895044451
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22181,6 +22181,12 @@
> [...]
>      githubId = 18734648;
>    };
> +  tebriel = {
> +    email = "tebriel@frodux.in";
> +    name = "tebriel";
> +    github = "tebriel";
> +    githubId = 821688;
> +  };

Please put this in a difference commit: `maintainers: add tebriel`.
