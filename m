From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Thu, 07 Dec 2023 16:05:49 +0000
Message-ID: <267084.rc1419203240@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1416102703@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1416102703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1419203240
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
> @@ -0,0 +1,22 @@
> [...]
> +What follows is a (very incomplete) overview of available scripts.
> +
> +
> +## Metadata
> +
> +### `get-maintainer.sh`
> +
> +`get-maintainer.sh [selector] [value]` returns a JSON object describing

Oh I'm just suggesting to not have the `[]` brackets. That usually indicates optional fields in the CLI, whereas if you don't have them it indicates a required field.
