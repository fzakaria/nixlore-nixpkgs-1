From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 07:42:46 +0000
Message-ID: <320189.rc1656629943@nixpkgs.nixlore.dev>
In-Reply-To: <320189.r2144517887@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.r2144517887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1656629943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    reprint
> +    verilogae
> +    pythonPackages.setuptools
> +  ];
> +
> +  nativeCheckInputs = [ pythonPackages.pytest ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Generally avoid `with`.
