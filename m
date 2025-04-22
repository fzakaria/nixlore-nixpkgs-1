From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 10:43:31 +0000
Message-ID: <400760.rc2053851785@nixpkgs.nixlore.dev>
In-Reply-To: <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2053851785
X-GitHub-Login: bengsparks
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

Not sure this is needed? As `passthru` is not run when building the package, this doesn't really do anything for you.
