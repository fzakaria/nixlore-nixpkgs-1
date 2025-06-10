From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.filesplit: init at 4.1.0
Date: Tue, 10 Jun 2025 14:23:12 +0000
Message-ID: <415441.rc2138045708@nixpkgs.nixlore.dev>
In-Reply-To: <415441.patch.e523c2c69c6a@nixpkgs.nixlore.dev>
References: <415441@nixpkgs.nixlore.dev> <415441.patch.e523c2c69c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415441#discussion_r2138045708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filesplit/default.nix b/pkgs/development/python-modules/filesplit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-QttXCK/IalnOVilWQaE0FYhFglQ1nXDLUX3nOFI5Vrc=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "filesplit" ];
> +
> +  meta = {

`changelog` missing
