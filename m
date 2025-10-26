From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-bash: init at 0.5.0
Date: Sun, 26 Oct 2025 16:24:15 +0000
Message-ID: <411170.rc2463904613@nixpkgs.nixlore.dev>
In-Reply-To: <411170.rc2463851806@nixpkgs.nixlore.dev>
References: <411170@nixpkgs.nixlore.dev> <411170.rc2463851806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411170#discussion_r2463904613
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-bash/default.nix b/pkgs/development/python-modules/colcon-bash/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  meta = {
> +    description = "Extension for colcon to provide Bash scripts";
> +    homepage = "http://colcon.readthedocs.io/";
> +    downloadPage = "https://github.com/colcon/colcon-bash";

The homepage of colcon is: http://colcon.readthedocs.io/
Because I use `fetchFromGithub` to build this package, the page, where I download the package is: "https://github.com/colcon/colcon-bash"
So -> No, I don't think it would be usefull to change something here
