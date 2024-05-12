From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 19:13:35 +0000
Message-ID: <310655.rc1597694489@nixpkgs.nixlore.dev>
In-Reply-To: <310655.rc1597681388@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.rc1597681388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597694489
X-GitHub-Login: fangpenlin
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

ah, sorry, didn't meant to throw these packages at your, forgot to add myself as an author 😅
