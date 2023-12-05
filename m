From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Tue, 05 Dec 2023 18:22:25 +0000
Message-ID: <267084.rc1416107905@nixpkgs.nixlore.dev>
In-Reply-To: <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1416107905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
> @@ -0,0 +1,22 @@
> [...]
> +and supporting data or nixlang files as needed.
> +
> +What follows is a (very incomplete) overview of available scripts.
> +
> +
> +## Metadata
> +
> +### `get-maintainer.sh`

Something this is missing is the motivation for why we need this. Can you describe the use case for this script here?
