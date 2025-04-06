From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:18:48 +0000
Message-ID: <396255.rc2030257292@nixpkgs.nixlore.dev>
In-Reply-To: <396255.rc2030243855@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.rc2030243855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030257292
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "FernandoCelmer";
> +    repo = pname;
> +    rev = "6a9971496ca8b7f53d0c78fe7859ca266583f866";

done
