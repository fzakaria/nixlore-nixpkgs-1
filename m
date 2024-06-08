From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-lint: init at 1.4.3
Date: Sat, 08 Jun 2024 08:39:27 +0000
Message-ID: <317455.rc1631970707@nixpkgs.nixlore.dev>
In-Reply-To: <317455.rc1631680249@nixpkgs.nixlore.dev>
References: <317455@nixpkgs.nixlore.dev> <317455.rc1631680249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317455#discussion_r1631970707
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-lint/package.nix b/pkgs/by-name/cm/cmake-lint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];
> +
> +  pythonImportsCheck = [ "cmakelint" ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest-cov

Should be good to go now
