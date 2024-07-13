From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:07:10 +0000
Message-ID: <326672.rc1676569250@nixpkgs.nixlore.dev>
In-Reply-To: <326672@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676569250
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemosis/default.nix b/pkgs/development/python-modules/nemosis/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pandas
> +    pyarrow
> +    requests
> +    xlrd
> +  ];
> +
> +  pythonImportsCheck = [ "nemosis" ];
> +  dontCheck = true; # require network and patching

```suggestion
  doCheck = false; # require network and patching
```
