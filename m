From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Tue, 21 May 2024 19:46:14 +0000
Message-ID: <311178.rc1608873292@nixpkgs.nixlore.dev>
In-Reply-To: <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev> <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#discussion_r1608873292
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    python3Packages.beautifulsoup4
> +    python3Packages.html5lib
> +    groff
> +  ];
> +
> +  pythonImportsCheck = ["cppman"];
> +
> +  meta = with lib; {

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
