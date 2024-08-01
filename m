From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Thu, 01 Aug 2024 04:11:59 +0000
Message-ID: <331174.rc1699376962@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1698379440@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1698379440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1699376962
X-GitHub-Login: greg-hellings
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

Resolved this. It also caused tests to run that showed sphinx-rtd-theme is required runtime dep, apparently.
