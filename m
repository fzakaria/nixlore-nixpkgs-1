From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 23:21:03 +0000
Message-ID: <328745.rc1685550219@nixpkgs.nixlore.dev>
In-Reply-To: <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev> <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#discussion_r1685550219
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  build-systems = [ setuptools ];
> +
> +  # no proper test available
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "json2html" ];
> +
> +  meta = {

Add changelog:

> https://github.com/softvar/json2html/releases/tag/v${version}
