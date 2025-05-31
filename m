From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.ossapi: init at 5.2.1
Date: Sat, 31 May 2025 07:41:15 +0000
Message-ID: <412122.rc2117493967@nixpkgs.nixlore.dev>
In-Reply-To: <412122.rc2117068913@nixpkgs.nixlore.dev>
References: <412122@nixpkgs.nixlore.dev> <412122.rc2117068913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412122#discussion_r2117493967
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osrparse/default.nix b/pkgs/development/python-modules/osrparse/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  optional-dependencies = {
> +    dev = [ hypothesis ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.dev;
> +
> +  pythonImportsCheck = [ "osrparse" ];
> +

Do you mean to add it somewhere else? It's already in nativeCheckInputs
