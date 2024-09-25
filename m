From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 1.46.2 -> 1.46.3
Date: Wed, 25 Sep 2024 15:14:03 +0000
Message-ID: <343868.rc1775431908@nixpkgs.nixlore.dev>
In-Reply-To: <343868.patch.c0be00a71657@nixpkgs.nixlore.dev>
References: <343868@nixpkgs.nixlore.dev> <343868.patch.c0be00a71657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343868#discussion_r1775431908
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -1,28 +1,28 @@
> [...]
> -  version = "1.46.2";
> +  version = "1.46.3";
>  
>    src = fetchFromGitHub {
>      owner = "denoland";
> -    repo = pname;
> +    repo = "deno";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
while we're at it
