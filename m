From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: clean, format and fix build
Date: Sun, 18 Aug 2024 21:37:22 +0000
Message-ID: <335539.rc1721065538@nixpkgs.nixlore.dev>
In-Reply-To: <335539.rc1720923023@nixpkgs.nixlore.dev>
References: <335539@nixpkgs.nixlore.dev> <335539.rc1720923023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335539#discussion_r1721065538
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -41,51 +47,70 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = hatch; };
> +    updateScript = nix-update-script { };
> +  };
>  
> -  meta = with lib; {
> +  meta = {

Totally fine. My remark was opinionated. Also, as long as there's no automated tools that enforce this, I can't really ask maintainers to do it.
