From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pickledb python package
Date: Mon, 19 May 2025 18:09:33 +0000
Message-ID: <405922.rc2096256375@nixpkgs.nixlore.dev>
In-Reply-To: <405922.patch.7e7e8b034d89@nixpkgs.nixlore.dev>
References: <405922@nixpkgs.nixlore.dev> <405922.patch.7e7e8b034d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405922#discussion_r2096256375
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pickledb/default.nix b/pkgs/development/python-modules/pickledb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    orjson
> +    aiofiles
> +  ];
> +

Any reason we're not running unit tests? https://github.com/patx/pickledb/blob/master/tests.py
