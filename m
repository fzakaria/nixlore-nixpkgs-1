From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Refine howto for adding a new maintainer
Date: Wed, 20 Mar 2024 00:22:42 +0000
Message-ID: <285253.rc1531304426@nixpkgs.nixlore.dev>
In-Reply-To: <285253.rc1531223157@nixpkgs.nixlore.dev>
References: <285253@nixpkgs.nixlore.dev> <285253.rc1531223157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285253#discussion_r1531304426
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -58,6 +58,10 @@
>           nix-build lib/tests/maintainers.nix
>  
>      See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +
> +    When creating a commit:
> +      * When adding a new maintainer, be aware of the current commit conventions:
> +        https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.

> while also providing a handy link if you're not currently sitting inside an editor.

Like, huh, a web browser?

But your argument has some basis. Let's reword it.
