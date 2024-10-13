From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 02:43:07 +0000
Message-ID: <348184.rc1797961357@nixpkgs.nixlore.dev>
In-Reply-To: <348184.r2364791599@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.r2364791599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797961357
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/git-blame-someone-else/package.nix b/pkgs/by-name/bs/git-blame-someone-else/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  # Give git-blame-someone-else some install checks for testing purpose.
> +  postInstallCheck = ''
> +    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"

im not sure that this is a useful test
