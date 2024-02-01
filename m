From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frp: 0.53.2 -> 0.54.0
Date: Thu, 01 Feb 2024 09:48:55 +0000
Message-ID: <285471.rc1474139421@nixpkgs.nixlore.dev>
In-Reply-To: <285471.patch.28022fbfe9e5@nixpkgs.nixlore.dev>
References: <285471@nixpkgs.nixlore.dev> <285471.patch.28022fbfe9e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285471#discussion_r1474139421
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/frp/default.nix b/pkgs/tools/networking/frp/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.54.0";
>  
>    src = fetchFromGitHub {
>      owner = "fatedier";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-/z/pZgB4PepJXXjOBuuq1wHXI2pn/KCxY9cdfANdWGQ=";
> +    sha256 = "sha256-K/Yyu8J1PT+rs/lLxhOXxMQ4winZF1zfD2BOBepzXeM=";

```suggestion
    hash = "sha256-K/Yyu8J1PT+rs/lLxhOXxMQ4winZF1zfD2BOBepzXeM=";
```
