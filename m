From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Sat, 09 Aug 2025 10:20:05 +0000
Message-ID: <393351.rc2264645546@nixpkgs.nixlore.dev>
In-Reply-To: <393351.rc2264636495@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.rc2264636495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2264645546
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    starlette
> +    httpx
> +  ];
> +
> +  pythonImportsCheck = [ "svcs" ];
> +
> +  meta = {
> +    description = "A Flexible Service Locator for Python";

I'll fix, though it's _[sic](https://github.com/hynek/svcs)_, I just copypasted
