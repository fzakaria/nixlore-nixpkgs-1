From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whool: init at 1.0.1
Date: Thu, 25 Jul 2024 08:10:38 +0000
Message-ID: <327887.rc1691028383@nixpkgs.nixlore.dev>
In-Reply-To: <327887.rc1689407943@nixpkgs.nixlore.dev>
References: <327887@nixpkgs.nixlore.dev> <327887.rc1689407943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327887#discussion_r1691028383
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dependencies = [
> +    manifestoo-core
> +    wheel
> +  ] ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ];

You should support it downstream if necessary.
Python 3.7 is already EOL.
