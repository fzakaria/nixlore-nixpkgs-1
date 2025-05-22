From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Thu, 22 May 2025 07:21:18 +0000
Message-ID: <407553.rc2101827912@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2100109174@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2100109174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2101827912
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,41 @@ buildGoModule rec {
> [...]
>    nativeInstallCheckInputs = [
> -    versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
> -  versionCheckProgramArg = "--version";
> +
>    doInstallCheck = true;
> +  installCheckPhase = ''

Im using https://nixpk.gs/pr-tracker.html
