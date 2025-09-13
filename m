From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Sat, 13 Sep 2025 00:03:04 +0000
Message-ID: <377405.rc2345635063@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1933876017@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1933876017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2345635063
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

Didn't realize that license could be a list. So added the second license to the package definition.
