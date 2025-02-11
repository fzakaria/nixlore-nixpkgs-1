From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:41:32 +0000
Message-ID: <381233.rc1951572767@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951542736@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951542736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951572767
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logassert/default.nix b/pkgs/development/python-modules/logassert/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    flake8
> +    pytestCheckHook
> +    structlog
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

 Yes indeed, this can be dropped.
