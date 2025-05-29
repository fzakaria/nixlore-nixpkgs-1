From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-output: init at 0.2.13
Date: Thu, 29 May 2025 09:37:25 +0000
Message-ID: <411825.rc2113587657@nixpkgs.nixlore.dev>
In-Reply-To: <411825.rc2112940009@nixpkgs.nixlore.dev>
References: <411825@nixpkgs.nixlore.dev> <411825.rc2112940009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411825#discussion_r2113587657
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-output/default.nix b/pkgs/development/python-modules/colcon-output/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  meta = {
> +    description = "Extension for colcon-core to customize the output in various ways";
> +    homepage = "http://colcon.readthedocs.io/";

No, you're wrong. the `homepage` is the one, I've put in there
