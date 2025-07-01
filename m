From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strain: init at 0.1.4
Date: Tue, 01 Jul 2025 13:39:38 +0000
Message-ID: <421472.rc2177636515@nixpkgs.nixlore.dev>
In-Reply-To: <421472.patch.92b04c99bb1d@nixpkgs.nixlore.dev>
References: <421472@nixpkgs.nixlore.dev> <421472.patch.92b04c99bb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421472#discussion_r2177636515
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strain/package.nix b/pkgs/by-name/st/strain/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [
> +    gmp
> +    mpfr
> +    libmpc
> +  ];
> +
> +  meta = {
> +    description = "A lightweight CPU stress-testing utility written in Rust.";

nit: I think [articles should not start the description field or end with a period](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

```suggestion
    description = "Lightweight CPU stress-testing utility written in Rust";
```
