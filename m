From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.debugpy: 1.8.12 -> 1.8.13
Date: Thu, 06 Mar 2025 21:08:54 +0000
Message-ID: <387707.rc1984053909@nixpkgs.nixlore.dev>
In-Reply-To: <387707.rc1984045993@nixpkgs.nixlore.dev>
References: <387707@nixpkgs.nixlore.dev> <387707.rc1984045993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387707#discussion_r1984053909
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -139,7 +139,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Implementation of the Debug Adapter Protocol for Python";
>      homepage = "https://github.com/microsoft/debugpy";
> -    changelog = "https://github.com/microsoft/debugpy/releases/tag/v${version}";
> +    changelog = "https://github.com/microsoft/debugpy/releases/tag/${src.tag}";

Oh yep, it's not required, but this was changed by the python update script.

It produces the same url, so I decided to keep it in.
