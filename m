From: "Kairixir" <Kairixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 4.0.0 -> 4.0.2
Date: Tue, 18 Mar 2025 12:06:26 +0000
Message-ID: <390194.rc2000900744@nixpkgs.nixlore.dev>
In-Reply-To: <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
References: <390194@nixpkgs.nixlore.dev> <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390194#discussion_r2000900744
X-GitHub-Login: Kairixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -84,28 +84,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        suffix = "linux-aarch64.deb";
> +        hash = "sha256-/ScJJa3NVwMiQ1VzOBqMnI8KxiEzlIbhaYW1Om25aTg=";
>        };
>        "x86_64-linux" = fetchArtifact {
> -        filename = "Spotube-linux-x86_64.deb";
> -        hash = "sha256-pk+xi7y0Qilmzk70T4u747zzFn4urZ6Kwuiqq+/q8uM=";
> +        suffix = "linux-x86_64.deb";
> +        hash = "sha256-cz6yrpVp/CVg7jhQHhxvJ+Lm8N+xpOF4dptT3phxxcY=";

```suggestion
        hash = "sha256-SM/lWUhXe20FCgneegn5As5a53YBsoDIMfIYhRBHWjI=";
```
