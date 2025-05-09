From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Fri, 09 May 2025 08:59:38 +0000
Message-ID: <402789.rc2081251655@nixpkgs.nixlore.dev>
In-Reply-To: <402789.rc2081147053@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.rc2081147053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2081251655
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "Holo` Command Line Interface";
> +    homepage = "https://github.com/holo-routing/holo-cli";
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = with lib.maintainers; [ themadbit ];
> +    license = lib.licenses.mit;
> +    mainProgram = "holo-cli";
> +    platforms = lib.platforms.all;
> +    badPlatforms = lib.platforms.darwin;

A better question is, does the CI check if it builds on just the two or all? If all, does `holo-daemon` checks suggest it only builds on linux, or fails to build only on darwin
