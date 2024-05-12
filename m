From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: init at 0.6.0
Date: Sun, 12 May 2024 21:53:11 +0000
Message-ID: <311060.rc1597721980@nixpkgs.nixlore.dev>
In-Reply-To: <311060.rc1597712838@nixpkgs.nixlore.dev>
References: <311060@nixpkgs.nixlore.dev> <311060.rc1597712838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311060#discussion_r1597721980
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    poetry-core
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

I think the intent for the module is to be primarily used as a dependency within other python tools - afaik, while there are three small utility scripts included, none of them are the "main program" so to speak. Here's the pypi page, with short readme: https://pypi.org/project/gguf/. Let me know if you'd still like me to specify one of them.
