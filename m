From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 10:39:06 +0000
Message-ID: <325279.rc1668400502@nixpkgs.nixlore.dev>
In-Reply-To: <325279.rc1667822747@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.rc1667822747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1668400502
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql-plugin/default.nix b/pkgs/development/python-modules/jupysql-plugin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # using pypi archive which includes pre-built assets
> +  src = fetchPypi {
> +    pname = "jupysql_plugin";
> +    inherit version;
> +    hash = "sha256-kuaKknbc00nLGwCUsULgUFT52yoptUH2mnUyGYbYYKk=";
> +  };
> +
> +  nativeBuildInputs = [

Thanks for pointing this out;
I wasn't aware of the new attributes.
This is now updated and amended 👍
