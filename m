From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 19:38:45 +0000
Message-ID: <330688.rc1699014304@nixpkgs.nixlore.dev>
In-Reply-To: <330688.rc1699012275@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.rc1699012275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1699014304
X-GitHub-Login: Sigmanificient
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

https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1698936382
