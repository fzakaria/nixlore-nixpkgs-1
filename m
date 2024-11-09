From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: correct path after 1st by-name migration
Date: Sat, 09 Nov 2024 12:40:34 +0000
Message-ID: <354753.rc1835353338@nixpkgs.nixlore.dev>
In-Reply-To: <354753.patch.44800d7c800e@nixpkgs.nixlore.dev>
References: <354753@nixpkgs.nixlore.dev> <354753.patch.44800d7c800e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354753#discussion_r1835353338
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -125,6 +125,9 @@ c759efa5e7f825913f9a69ef20f025f50f56dc4d
>  # python3Packages: format with nixfmt
>  59b1aef59071cae6e87859dc65de973d2cc595c0
>  
> +# treewide: migrate packages to pkgs/by-name, take 1
> +571c71e6f73af34a229414f51585738894211408

This should go at the bottom.
