From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: unstable-2023-09-20 -> unstable-2024-06-28
Date: Sun, 30 Jun 2024 15:25:13 +0000
Message-ID: <323333.rc1660201918@nixpkgs.nixlore.dev>
In-Reply-To: <323333.rc1659788573@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev> <323333.rc1659788573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333#discussion_r1660201918
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -46,24 +48,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    # installCheck tries to build_ext again
>    doInstallCheck = false;
>  
>    postInstall = ''
>      mkdir -p $out/etc/udev/rules.d
> -    cp $src/config/99-glasgow.rules $out/etc/udev/rules.d
> +    cp $src/config/70-cypress.rules $out/etc/udev/rules.d

https://github.com/GlasgowEmbedded/glasgow/blob/00ad180b0a0a5d1e56f1d1be4a53fcbea4ff590b/docs/manual/src/build.rst#factory-flashing
