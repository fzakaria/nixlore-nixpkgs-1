From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xgi: init at 0.10
Date: Sat, 19 Apr 2025 23:22:22 +0000
Message-ID: <400191.rc2051598981@nixpkgs.nixlore.dev>
In-Reply-To: <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev> <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191#discussion_r2051598981
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  pythonImportsCheck = ["xgi"];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${builtins.replaceStrings ["."] [""] version}";
> +    description = "Software for higher-order networks";
> +    homepage = "https://xgi.readthedocs.io/";
> +    license = with licenses; [bsd3];

```suggestion
    license = with licenses; [ bsd3 ];
```
