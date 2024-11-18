From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 14:26:58 +0000
Message-ID: <356882.rc1846682098@nixpkgs.nixlore.dev>
In-Reply-To: <356882.r2442758844@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.r2442758844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846682098
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-profiling/default.nix b/pkgs/development/python-modules/pytest-profiling/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-virtualenv
> +    pytestCheckHook
> +  ];
> +
> +  # ValueError: 'int' is not callable
> +  doCheck = false;

You have both `disabledTests = [ ... ]` and `doCheck = false`
