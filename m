From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castxml: unbreak binary by adding llvm to buildInputs
Date: Sat, 08 Jun 2024 02:19:59 +0000
Message-ID: <318140.rc1631824868@nixpkgs.nixlore.dev>
In-Reply-To: <318140.patch.fff1d11f45b7@nixpkgs.nixlore.dev>
References: <318140@nixpkgs.nixlore.dev> <318140.patch.fff1d11f45b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318140#discussion_r1631824868
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libffi
>      libxml2
>      zlib
> +    llvm

```suggestion
    llvm
    zlib
```

Alphabetical order, since order is relevant in lists.
