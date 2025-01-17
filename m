From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Fri, 17 Jan 2025 15:53:46 +0000
Message-ID: <361155.rc1920393819@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc1918633019@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc1918633019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1920393819
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    psutil
> +    pybcj
> +    pycryptodomex
> +    pyppmd
> +    pyzstd
> +    texttable
> +  ];
> +

I've enabled for tests for all of the packages that have them. Most of them have tests available. The unrar2-cffi tests aren't passing, unfortunately.
