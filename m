From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Fri, 16 May 2025 12:59:41 +0000
Message-ID: <407423.rc2093002517@nixpkgs.nixlore.dev>
In-Reply-To: <407423.rc2092994172@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.rc2092994172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2093002517
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  dependencies = [
> +    typing-extensions
> +    xeddsa
> +  ];
> +
> +  # test dependency, 'oldmemo' not available in Nixpkgs, yet
> +  # disabling specific tests disables the whole test suite

Sure. Needs to be in this PR?
