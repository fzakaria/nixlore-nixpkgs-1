From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 11:24:34 +0000
Message-ID: <400760.rc2053911522@nixpkgs.nixlore.dev>
In-Reply-To: <400760.rc2053851785@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.rc2053851785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2053911522
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +        "--version"
> +      ];
> +    };
> +    help = {
> +      command = [
> +        "scspell"
> +        "--help"
> +      ];

I've removed it.
