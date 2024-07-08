From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 10:41:45 +0000
Message-ID: <325279.rc1668403618@nixpkgs.nixlore.dev>
In-Reply-To: <325279.rc1667826534@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.rc1667826534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1668403618
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    hatchling
> +    hatch-jupyter-builder
> +    hatch-nodejs-version
> +    jupyterlab
> +  ];
> +
> +  propagatedBuildInputs = [

Updated and amended 👍
