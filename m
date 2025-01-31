From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.33.1 -> 0.34.3
Date: Fri, 31 Jan 2025 08:44:53 +0000
Message-ID: <378217.rc1936877868@nixpkgs.nixlore.dev>
In-Reply-To: <378217.patch.37b69d35c715@nixpkgs.nixlore.dev>
References: <378217@nixpkgs.nixlore.dev> <378217.patch.37b69d35c715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378217#discussion_r1936877868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -12,24 +12,19 @@
> [...]
> -  cargoHash = "sha256-aCBEL+Jx4Kk7PWsxIgpdRdI7AnUAUEtRU4+JMxQ4Swk=";
> +  cargoHash = "sha256-ro2RbXDf9TsU6WdI1tGzCix+xTJVxzN38vyVZonAuUg=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  # error: linker `aarch64-linux-gnu-gcc` not found
> -  postPatch = ''
> -    rm .cargo/config.toml

Seems like it :)
