From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Mon, 19 Aug 2024 03:21:33 +0000
Message-ID: <335100.rc1721168454@nixpkgs.nixlore.dev>
In-Reply-To: <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1721168454
X-GitHub-Login: emilazy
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

This should be in a separate file and included in the `patches` list. (A comment with a link to the PR would be good too.)

If we’re going to ship one patch we might as well ship your https://github.com/kronenthaler/openstep-parser/pull/30 too so that we can check it works with the tests?
