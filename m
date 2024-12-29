From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelstone-han: 13.0.3 -> 16.0.3
Date: Sun, 29 Dec 2024 22:24:17 +0000
Message-ID: <348730.rc1899201403@nixpkgs.nixlore.dev>
In-Reply-To: <348730.patch.c11ccd86353f@nixpkgs.nixlore.dev>
References: <348730@nixpkgs.nixlore.dev> <348730.patch.c11ccd86353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348730#discussion_r1899201403
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babelstone-han/package.nix b/pkgs/by-name/ba/babelstone-han/package.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "16.0.2";
>  
>    src = fetchzip {
>      # upstream download links are unversioned, so hash changes
> -    url = "https://web.archive.org/web/20200210125314/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
> -    hash = "sha256-LLhNtHu2hh5DY2XVSrLuVzzR6OtMdSSHetyA0k1IFs0=";
> +    url = "http://web.archive.org/web/20241108030253/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
> +    hash = "sha256-mrZkrsTfbOsydo0TVv69o5zW1fLtDDj5QM579o0g13k=";

```suggestion
    hash = "sha256-iknBM7M94YQkJjKZ7Z37I8JiIcGiznc8dtJU8P75SB4=";
```
is the hash I got.
