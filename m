From: "kawaiiepic" <kawaiiepic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wvkbd: 0.15 -> 0.16
Date: Wed, 29 Jan 2025 22:48:34 +0000
Message-ID: <377795.rc1934760454@nixpkgs.nixlore.dev>
In-Reply-To: <377795.rc1934732836@nixpkgs.nixlore.dev>
References: <377795@nixpkgs.nixlore.dev> <377795.rc1934732836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377795#discussion_r1934760454
X-GitHub-Login: kawaiiepic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
> @@ -10,17 +10,18 @@
> [...]
> +  version = "0.16";
>  
>    src = fetchFromGitHub {
>      owner = "jjsullivan5196";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-9gDxMH1hghqjcXlbda7CHjDdjcjApjjie7caihKIg9M=";
> +    sha256 = "sha256-8KRJsx0Zv1VH/lR/QEE9kkzEY2qWihHaog2YxgNd4Rs=";

is there any difference between sha256 vs hash, or is this just personally preference?
