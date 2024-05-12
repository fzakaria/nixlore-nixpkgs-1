From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:39:30 +0000
Message-ID: <310655.rc1597681388@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597681388
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command line tools for BeanHub or Beancount users";
> +    homepage = "https://github.com/LaunchPlatform/beanhub-cli/";
> +    changelog = "https://github.com/LaunchPlatform/beanhub-cli/releases/tag/${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ ambroisie ];

I don't want to maintain this package, I don't make use of it.

Please add yourself to the maintainer list (in a commit named `maintains: add <handle>` beforein accordance with the [contributing docs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) :-).
