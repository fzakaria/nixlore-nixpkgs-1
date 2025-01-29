From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Wed, 29 Jan 2025 13:23:54 +0000
Message-ID: <377405.rc1933876017@nixpkgs.nixlore.dev>
In-Reply-To: <377405.r2581007638@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.r2581007638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1933876017
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      Lintrunner is a tool that runs linters by deciding which files need to be
> +      linted, invoking linters according to a common protocol, and gathering
> +      results and presenting them to users.
> +    '';
> +    homepage = "https://github.com/suo/lintrunner";
> +    changelog = "https://github.com/suo/lintrunner/releases/tag/v${version}";
> +    mainProgram = "lintrunner";
> +    license = licenses.mit;

dual license?
https://github.com/suo/lintrunner/blob/1b70da01a6a9237c0f60b07d017f6fb60f49ac8c/Cargo.toml#L7
