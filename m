From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sun, 10 Nov 2024 11:34:37 +0000
Message-ID: <346040.rc1835668764@nixpkgs.nixlore.dev>
In-Reply-To: <346040.r2425735613@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev> <346040.r2425735613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835668764
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ];
> +
> +  postFixup = ''
> +    ln -s $out/bin/hex-patch $out/bin/hexpatch
> +  '';
> +
> +  meta = {
> +    description = "A binary patcher and editor written in Rust with terminal user interface.";

We try to avoid an indefinite article in descriptions.

See https://github.com/NixOS/nixpkgs/tree/00cd61f517aa325478e9f743d572f65d2bbcb16a/pkgs#meta-attributes and/or https://github.com/NixOS/nixpkgs/pull/317959

```suggestion
    description = "Binary patcher and editor written in Rust with terminal user interface.";
```
