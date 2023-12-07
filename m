From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Thu, 07 Dec 2023 17:26:54 +0000
Message-ID: <267084.rc1419334043@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1416102703@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1416102703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1419334043
X-GitHub-Login: nicoonoclaste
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

Oh yes sorry.  IDK how I hecked that, since I put the brackets around `selector` to mean it's optional (and misread you as saying the term “is not optimal” instead...)
