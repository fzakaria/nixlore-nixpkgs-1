From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmi: 0.31.0 -> 0.40.0, useFetchCargoVendor, use nix-update-script
Date: Wed, 12 Feb 2025 16:04:31 +0000
Message-ID: <380477.rc1952949688@nixpkgs.nixlore.dev>
In-Reply-To: <380477.patch.c0bde8027cc6@nixpkgs.nixlore.dev>
References: <380477@nixpkgs.nixlore.dev> <380477.patch.c0bde8027cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380477#discussion_r1952949688
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
> @@ -2,27 +2,24 @@
> [...]
>    pname = "wasmi";
> -  version = "0.31.0";
> +  version = "0.40.0";
>  
>    src = fetchFromGitHub {
>      owner = "paritytech";
>      repo = "wasmi";
>      rev = "v${version}";

we could even update this while we're at it

```suggestion
    tag = "v${version}";
```
