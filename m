From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdeconnect-macos: init at master-5196-macos
Date: Mon, 14 Jul 2025 11:32:54 +0000
Message-ID: <425048.rc2204675075@nixpkgs.nixlore.dev>
In-Reply-To: <425048.patch.160e618c6e9e@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev> <425048.patch.160e618c6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048#discussion_r2204675075
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18710,6 +18710,12 @@
> [...]
>      name = "oidro";
>    };
> +  ojii3 = {
> +    name = "OJII3";
> +    email = "ojii3.dev@gmail.com";
> +    github = "OJII3";
> +    githubId = 84656786;
> +  };

1. Maintainer entry should be added in a separate commit (within this PR, not a new PR!) that precedes the new content
