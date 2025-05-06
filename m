From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Tue, 06 May 2025 06:08:45 +0000
Message-ID: <404226.rc2074784538@nixpkgs.nixlore.dev>
In-Reply-To: <404226.rc2072732271@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.rc2072732271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2074784538
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  buildAndTestSubdir = "lux-cli";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-duyaLqwiprrGATTA9ZmvzNaOhnrq1EdlCNobBUCFYUc=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

I would argue that `pname` and `src.repo` are semantically different, but that's not the case here.
