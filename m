From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:03:56 +0000
Message-ID: <405028.rc2318916736@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318916736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,144 @@
> [...]
> +  inherit version pname;
>  
> -  appimageContents = appimageTools.extract {
> -    inherit pname version src;
> +  src = fetchFromGitHub {
> +    owner = "artisan-roaster-scope";
> +    repo = "artisan";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
