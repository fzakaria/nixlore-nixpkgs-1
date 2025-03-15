From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrr: 0.10.0 -> 0.10.1
Date: Sat, 15 Mar 2025 14:31:04 +0000
Message-ID: <390008.rc1996888778@nixpkgs.nixlore.dev>
In-Reply-To: <390008.patch.dbb97d9f1c74@nixpkgs.nixlore.dev>
References: <390008@nixpkgs.nixlore.dev> <390008.patch.dbb97d9f1c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390008#discussion_r1996888778
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrr/package.nix b/pkgs/by-name/nr/nrr/package.nix
> @@ -11,27 +11,18 @@
>  }:
>  rustPlatform.buildRustPackage rec {
>    pname = "nrr";
> -  version = "0.10.0";
> -  __structuredAttrs = true;
> +  version = "0.10.1";
> +  strictDeps = true;

```suggestion
```

`strictDeps` is already set by default for rust packages.
