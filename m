From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add the -lts and -sts aliases to dotnet
Date: Tue, 17 Oct 2023 19:18:02 +0000
Message-ID: <261695.rc1362643470@nixpkgs.nixlore.dev>
In-Reply-To: <261695.patch.5ce3615e6737@nixpkgs.nixlore.dev>
References: <261695@nixpkgs.nixlore.dev> <261695.patch.5ce3615e6737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261695#discussion_r1362643470
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -4,7 +4,7 @@
>  , pytestCheckHook
>  , pycparser
>  , psutil
> -, dotnet-sdk
> +, dotnet-sdk-sts

This should be -lts, as that's what the non-prefixed version refers to
