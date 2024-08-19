From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Mon, 19 Aug 2024 23:44:38 +0000
Message-ID: <335100.rc1722513302@nixpkgs.nixlore.dev>
In-Reply-To: <335100.rc1721168454@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.rc1721168454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1722513302
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +         description='OpenStep plist reader into python objects',
> +    -    long_description=long_description,
> +    +    long_description=open(\"README.md\").read(),
> +         url=\"http://github.com/kronenthaler/openstep-parser\",
> +         version=find_version(\"openstep_parser\", \"__init__.py\"),
> +         license='BSD License',
> +    " | git apply
> +  '';

they send a patch fix, removed the patch
