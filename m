From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-distributed-owners: init at 0.1.11
Date: Mon, 23 Jun 2025 13:17:17 +0000
Message-ID: <418605.rc2161616600@nixpkgs.nixlore.dev>
In-Reply-To: <418605.rc2161098501@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev> <418605.rc2161098501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605#discussion_r2161616600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4071,6 +4071,12 @@
>        }
>      ];
>    };
> +  cameroncuttingedge = {
> +    email = "buckets-taxiway5l@icloud.com";
> +    github = "cameroncuttingedge";
> +    githubId = 10954866;

Didn't notice that 😅 we should have CI check maintainer entries
