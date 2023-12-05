From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Tue, 05 Dec 2023 18:20:43 +0000
Message-ID: <267084.rc1416106020@nixpkgs.nixlore.dev>
In-Reply-To: <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1416106020
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
> @@ -0,0 +1,22 @@
> [...]
> +a given nixpkgs maintainer, equivalent to `lib.maintainers.${x} // { handle = x; }`.
> +
> +The maintainer is designated by a `selector` which must be one of:
> +- `handle` (default): the maintainer's attribute name in `lib.maintainers`;
> +- `email`, `name`, `github`, `githubId`, `matrix`, `name`:
> +  attributes of the maintainer's object, matched exactly;
> +  see [`maintainer-list.nix`] for the fields' definition.
> +

An example would be really helpful here, once with the default and once with another selector
