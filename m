From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 19:36:54 +0000
Message-ID: <330688.rc1699012275@nixpkgs.nixlore.dev>
In-Reply-To: <330688.r2210982026@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.r2210982026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1699012275
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,54 @@
> [...]
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch2,
>    mock,
> -  nose,
>    pexpect,
>    pyserial,
> +  enum-compat,

This is for Python < 3.4. There was a reason why `pythonOlder` mentioned 3.5 on line 19.
