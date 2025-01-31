From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 31 Jan 2025 22:26:57 +0000
Message-ID: <377405.rc1938049220@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1933876017@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1933876017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1938049220
X-GitHub-Login: PrestonHager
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

I left an issue in the upstream repository, [#84](https://github.com/suo/lintrunner/issues/84). If I were to guess, it's meant to be MIT and the other one is from Cargo doing something. In the meantime, is there a dual license option we can do to specify both licenses for the nix package?
