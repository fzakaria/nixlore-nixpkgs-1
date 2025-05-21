From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Wed, 21 May 2025 14:13:57 +0000
Message-ID: <407553.rc2100413709@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2100109174@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2100109174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2100413709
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

Yeah but is very interesting tell me when i can switch on it.
Also great job.
