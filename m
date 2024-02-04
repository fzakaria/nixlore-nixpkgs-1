From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: 0.18.1 -> 0.20.4
Date: Sun, 04 Feb 2024 06:26:02 +0000
Message-ID: <286217.rc1477186796@nixpkgs.nixlore.dev>
In-Reply-To: <286217.patch.df3419ca7c1d@nixpkgs.nixlore.dev>
References: <286217@nixpkgs.nixlore.dev> <286217.patch.df3419ca7c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286217#discussion_r1477186796
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xcp/default.nix b/pkgs/tools/misc/xcp/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = "tarka";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-uZnKrWD3a3TpdKplLxzCKacfpuoo3vrCZmFsePIxR18=";
> +    sha256 = "sha256-zAWXk+PcSyIEMErPg8oFSaQfvsswIx0KNvCrkzgBZ9Y=";

```suggestion
    hash = "sha256-zAWXk+PcSyIEMErPg8oFSaQfvsswIx0KNvCrkzgBZ9Y=";
```
