From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Sat, 24 May 2025 17:45:58 +0000
Message-ID: <410379.rc2105893118@nixpkgs.nixlore.dev>
In-Reply-To: <410379.patch.edf597637797@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev> <410379.patch.edf597637797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#discussion_r2105893118
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oic/default.nix b/pkgs/development/python-modules/oic/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    responses
> +    testfixtures
> +  ];
> +
> +  pythonImportsCheck = [ "oic" ];
> +
> +  meta = {
> +    description = "A complete OpenID Connect implementation in Python";

```suggestion
    description = "OpenID Connect implementation in Python";
```
