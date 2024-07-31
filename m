From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Wed, 31 Jul 2024 15:29:04 +0000
Message-ID: <331174.rc1698715022@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1698379440@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1698379440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1698715022
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pytest-mock,
> +  pytest-runner,
> +  tqdm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lox";
> +  version = "0.12.0";

you need to provide both `pyproject` and `build-system` for it to work
setting `pyproject` just disable the legacy build, there no need for a `pyproject.toml` to be present (itmight be a bit confusing ik)
