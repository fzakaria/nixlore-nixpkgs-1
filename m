From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.7.2 -> 3.9.1
Date: Thu, 05 Jun 2025 17:27:17 +0000
Message-ID: <410305.rc2129472243@nixpkgs.nixlore.dev>
In-Reply-To: <410305.patch.9435c037d339@nixpkgs.nixlore.dev>
References: <410305@nixpkgs.nixlore.dev> <410305.patch.9435c037d339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410305#discussion_r2129472243
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [ ]; # TODO
> +
> +  disabledTestPaths = [ ]; # TODO
> +
> +  disabledTests = [ ]; # TODO
> +
> +  pythonImportsCheck = [
> +    "snowflake.core" # TODO

please address all your todos
