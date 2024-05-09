From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.skein: unbreak by patching distutils,
Date: Thu, 09 May 2024 10:33:56 +0000
Message-ID: <310218.rc1595276738@nixpkgs.nixlore.dev>
In-Reply-To: <310218.rc1594988112@nixpkgs.nixlore.dev>
References: <310218@nixpkgs.nixlore.dev> <310218.rc1594988112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310218#discussion_r1595276738
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -10,6 +11,7 @@
>  , hadoop
>  , pytestCheckHook
>  , python
> +, versioneer

Thanks for the review. Done.
