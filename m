From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 22:47:38 +0000
Message-ID: <414273.rc2130766751@nixpkgs.nixlore.dev>
In-Reply-To: <414273.patch.6f28c8729eae@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.patch.6f28c8729eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2130766751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    gnum4
> +    perl
> +    texliveBasic
> +  ];
> +
> +  pythonImportsCheck = [ "cypari" ];
> +
> +  preCheck = ''rm -r cypari'';

Since you set checkPhase include it in there.
