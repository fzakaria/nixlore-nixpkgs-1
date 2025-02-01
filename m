From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sat, 01 Feb 2025 13:24:15 +0000
Message-ID: <378389.rc1938275410@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1938275410
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ duckdb ];
> +
> +  pythonImportsCheck = [ "logica" ];
> +
> +  meta = with lib; {
> +    description = "Logica is an open source declarative logic programming language for data manipulation.";

The description should not start with the package name and should not end with `.`
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
