From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 01:10:40 +0000
Message-ID: <371449.rc1906210015@nixpkgs.nixlore.dev>
In-Reply-To: <371449.rc1905917963@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.rc1905917963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1906210015
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace-fail '"pytest-runner"' '"pytest"'
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +    pytest_7

In any case no need to use an older pytest/pytestCheckHook.
