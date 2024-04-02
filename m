From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.orbax-checkpoint: 0.5.5 -> 0.5.7
Date: Tue, 02 Apr 2024 22:47:08 +0000
Message-ID: <300913.rc1548713604@nixpkgs.nixlore.dev>
In-Reply-To: <300913.rc1548698463@nixpkgs.nixlore.dev>
References: <300913@nixpkgs.nixlore.dev> <300913.rc1548698463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300913#discussion_r1548713604
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -1,43 +1,43 @@
> [...]
> -, pytest-xdist
> -, pytestCheckHook
> -, pythonOlder
>  , pyyaml
>  , tensorstore
>  , typing-extensions
> +, pytest-xdist
> +, pytestCheckHook

It was for re-ordering according to the coding-style.
I removed that from this PR.
