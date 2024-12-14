From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sat, 14 Dec 2024 23:49:22 +0000
Message-ID: <364325.rc1885428410@nixpkgs.nixlore.dev>
In-Reply-To: <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885428410
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "sandreas";
> -    repo = pname;
> +    repo = "tone";
>      rev = "v${version}";
> -    sha256 = "sha256-HhXyOPoDtraT7ef0kpE7SCQbvGFLrTddzS6Kdu0LxW4=";
> +    hash = "sha256-fe0fcX617vsRdu42FEan181Zh5Todt9FLtOuD+C7yqA=";

I got a hash mismatch

Most likely upstream deleted and made a new 0.2.3 release https://github.com/sandreas/tone/issues/77#issuecomment-2543319050

```
error: hash mismatch in fixed-output derivation '/nix/store/9y5bgmn5il6fpwkgzhwi8sld7i6fpvi9-source.drv':
        likely URL: https://github.com/sandreas/tone/archive/v0.2.3.tar.gz
         specified: sha256-fe0fcX617vsRdu42FEan181Zh5Todt9FLtOuD+C7yqA=
            got:    sha256-NBFAPEeUKZgyfNlvcOBS1IpktEnI+fOd9WLj0ByzpLY=
```
