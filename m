From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:21:18 +0000
Message-ID: <354836.rc1835529237@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1835521552@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1835521552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835529237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darkgraylib/default.nix b/pkgs/development/python-modules/darkgraylib/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  toml,
> +  pygments,
> +  pytestCheckHook,
> +  pytest-kwparametrize,
> +  pkgs,
> +}:

No point in nitpicking if the action does it. If the formatter thinks this is off, then it will fire.
