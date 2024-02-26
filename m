From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decent-sampler: 1.9.4 -> 1.10.0
Date: Mon, 26 Feb 2024 02:06:46 +0000
Message-ID: <291377.rc1501970448@nixpkgs.nixlore.dev>
In-Reply-To: <291377.patch.35f73ca4318b@nixpkgs.nixlore.dev>
References: <291377@nixpkgs.nixlore.dev> <291377.patch.35f73ca4318b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291377#discussion_r1501970448
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -10,22 +12,40 @@
> [...]
> +  version = "1.10.0";
>  
> -  decent-sampler = stdenv.mkDerivation {
> +  decent-sampler = stdenv.mkDerivation rec {
>      inherit pname version;
>  
>      src = fetchzip {
>        # dropbox link: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\

```suggestion
      # dropbox links: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa
```
