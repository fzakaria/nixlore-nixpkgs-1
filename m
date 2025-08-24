From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add beanhub-inbox and release beanhub-cli 3 0
Date: Sun, 24 Aug 2025 20:04:24 +0000
Message-ID: <422249.rc2296789334@nixpkgs.nixlore.dev>
In-Reply-To: <422249.patch.7279028383e7@nixpkgs.nixlore.dev>
References: <422249@nixpkgs.nixlore.dev> <422249.patch.7279028383e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422249#discussion_r2296789334
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-inbox/default.nix b/pkgs/development/python-modules/beanhub-inbox/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pydantic
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-factoryboy
> +    pytest-mock
> +    pytestCheckHook

Could you also add the versionCheckHook here? I added it in my PR
