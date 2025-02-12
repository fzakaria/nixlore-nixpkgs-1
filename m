From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-flex_3: inits at version 3.2.11
Date: Wed, 12 Feb 2025 13:47:56 +0000
Message-ID: <381176.rc1952680649@nixpkgs.nixlore.dev>
In-Reply-To: <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev> <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176#discussion_r1952680649
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-flex_3/package.nix b/pkgs/by-name/re/re-flex_3/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "out"
> +    "bin"
> +    "dev"
> +  ];
> +
> +  meta = {
> +    description = ''
> +      A high-performance C++ regex library and lexical analyzer generator with Unicode support.

```suggestion
      High-performance C++ regex library and lexical analyzer generator with Unicode support
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
