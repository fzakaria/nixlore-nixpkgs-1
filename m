From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Thu, 07 Dec 2023 16:00:42 +0000
Message-ID: <267084.rc1419194136@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1416107905@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1416107905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1419194136
X-GitHub-Login: nicoonoclaste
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

Not sure what you mean there, since the motivation seems self evident:
it's a tool for looking up maintainers, to get their other attributes; one uses it when they need to find a maintainers' github/matrix/whatever handle.

Should I write stg. like this?
> This allows looking up a maintainer's attrset (including GitHub and Matrix handles, email address etc.) based on any of their handles, more correctly and robustly than text search through `maintainers-list.nix`.
