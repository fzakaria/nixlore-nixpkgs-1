From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 23:11:04 +0000
Message-ID: <340573.rc1749389296@nixpkgs.nixlore.dev>
In-Reply-To: <340573.rc1749345099@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev> <340573.rc1749345099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#discussion_r1749389296
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
> @@ -12,7 +12,7 @@
>    pytestCheckHook,
>    pytest-mock,
>    pyvisa-sim,
> -  stdenv,
> +  stdenvNoCC,

Changed to stdenv. I was asked to use `stdenvNoCC` in another PR yesterday. Perhaps it's per reviewers' preference? Happy to set it either way.
