From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sun, 09 Feb 2025 22:59:14 +0000
Message-ID: <378389.rc1948261445@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc1947310357@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc1947310357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1948261445
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dependencies = [ duckdb ];
> +
> +  pythonImportsCheck = [ "logica" ];
> +
> +  meta = {
> +    description = "Declarative logic programming language for data manipulation";
> +    homepage = "https://logica.dev/";

I can't either. No problem, thanks.
