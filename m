From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Sun, 13 Apr 2025 20:47:42 +0000
Message-ID: <398406.rc2041207952@nixpkgs.nixlore.dev>
In-Reply-To: <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2041207952
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    openssl
> +  ];
> +
> +  # Integration tests require internet access for dictionaries
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An unholy spellchecker for code";

```suggestion
    description = "Unholy spellchecker for code";
```
See [README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
> Not start with the definite or an indefinite article.
