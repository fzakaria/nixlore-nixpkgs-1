From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.debugpy: 1.8.12 -> 1.8.13
Date: Thu, 06 Mar 2025 21:02:19 +0000
Message-ID: <387707.rc1984045993@nixpkgs.nixlore.dev>
In-Reply-To: <387707.patch.4c10d728b07d@nixpkgs.nixlore.dev>
References: <387707@nixpkgs.nixlore.dev> <387707.patch.4c10d728b07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387707#discussion_r1984045993
X-GitHub-Login: drupol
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

I don't think this change was required.
