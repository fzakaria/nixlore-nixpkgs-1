From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions: add ms-python.flake8 and ms-python.pylint, update ms-python.black-formatter
Date: Sat, 20 Jul 2024 17:13:49 +0000
Message-ID: <328632.rc1685505116@nixpkgs.nixlore.dev>
In-Reply-To: <328632.patch.2a8375b956a0@nixpkgs.nixlore.dev>
References: <328632@nixpkgs.nixlore.dev> <328632.patch.2a8375b956a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328632#discussion_r1685505116
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3178,15 +3178,19 @@ let
> [...]
>            homepage = "https://github.com/microsoft/vscode-black-formatter";
> -          license = licenses.mit;
> -          maintainers = with maintainers; [ sikmir ];
> +          license = lib.licenses.mit;
> +          maintainers = [
> +            lib.maintainers.amadejkastelic
> +            lib.maintainers.sikmir
> +          ];

> maintainers = with lib.maintainers; [ ]

FYI, this pattern is acceptable. But what you have done also is. I'm not asking for changing anything, just informing of the possibilities.
