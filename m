From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Wed, 06 Nov 2024 08:13:42 +0000
Message-ID: <350730.rc1830558375@nixpkgs.nixlore.dev>
In-Reply-To: <350730.patch.838a9fd7f87b@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.patch.838a9fd7f87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1830558375
X-GitHub-Login: FliegendeWurst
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

Is this really a runtime dependency?
