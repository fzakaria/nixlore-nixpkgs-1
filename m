From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granian: init at 1.5.2
Date: Tue, 27 Aug 2024 17:34:31 +0000
Message-ID: <337746.rc1733278873@nixpkgs.nixlore.dev>
In-Reply-To: <337746.patch.ae9471fd64ee@nixpkgs.nixlore.dev>
References: <337746@nixpkgs.nixlore.dev> <337746.patch.ae9471fd64ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337746#discussion_r1733278873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  python3,

```suggestion
```

Since we're already passing in `python3Packages`, use that directly
also, `python3Packages` is preferred to ensure that the correct package sets are chosen during cross-compilation, in other words, to ensure "splicing" works correctly
