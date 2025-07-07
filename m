From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] malloc improvements
Date: Mon, 07 Jul 2025 06:00:18 +0000
Message-ID: <423081.rc2189044994@nixpkgs.nixlore.dev>
In-Reply-To: <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev> <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081#discussion_r2189044994
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +        install $archive $out/lib
> +      done
> +    '');
> +
> +  meta = {
> +    description = "Public domain cross platform lock free thread caching 16-byte aligned memory allocator implemented in C";
> +    homepage = " https://github.com/mjansson/rpmalloc";
> +    changelog = "https://github.com/mjansson/rpmalloc/blob/${src.rev}/CHANGELOG";

```suggestion
    changelog = "https://github.com/mjansson/rpmalloc/blob/${finalAttrs.src.rev}/CHANGELOG";
```
