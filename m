From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Sat, 24 May 2025 17:46:17 +0000
Message-ID: <410379.rc2105893149@nixpkgs.nixlore.dev>
In-Reply-To: <410379.patch.acab3b948825@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev> <410379.patch.acab3b948825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#discussion_r2105893149
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ];
> +
> +  doCheck = false; # needs a rucio.cfg
> +
> +  pythonImportsCheck = [ "rucio" ];
> +
> +  meta = {
> +    description = "A tool for Scientific Data Management";

```suggestion
    description = "Tool for Scientific Data Management";
```
