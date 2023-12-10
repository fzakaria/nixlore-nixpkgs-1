From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Sun, 10 Dec 2023 23:46:07 +0000
Message-ID: <272083.rc1421841775@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1419944676@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1419944676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1421841775
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,69 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +### Make one PR for each change
> +
> +Don't have multiple changes in one PR, instead split it up into multiple ones.
> +
> +This keeps the conversation focused and has a higher chance of getting merged.
> +
> +### Name the interface appropriately

I added

> If you don't know what name to choose, indicate this as a discussion point in the PR.

to this item. I don't think we could have very concrete guidelines here for now.
