From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Wed, 06 Nov 2024 17:37:43 +0000
Message-ID: <350730.rc1831462266@nixpkgs.nixlore.dev>
In-Reply-To: <350730.rc1830558375@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.rc1830558375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1831462266
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    packaging
> +    pluggy
> +    pycodestyle
> +    pycparser
> +    pyopenssl
> +    pyparsing
> +    pysocks
> +    pytest

it isn't, good catch!
