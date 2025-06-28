From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsend: 0.2.76 -> 0.2.77
Date: Sat, 28 Jun 2025 02:40:01 +0000
Message-ID: <419888.rc2173092995@nixpkgs.nixlore.dev>
In-Reply-To: <419888.patch.e2ddb6372b95@nixpkgs.nixlore.dev>
References: <419888@nixpkgs.nixlore.dev> <419888.patch.e2ddb6372b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419888#discussion_r2173092995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsend/package.nix b/pkgs/by-name/ff/ffsend/package.nix
> @@ -22,46 +22,24 @@ assert (x11Support && usesX11) -> xclip != null || xsel != null;
> [...]
>    pname = "ffsend";
> -  version = "0.2.76";
> +  version = "0.2.77";
>  
>    src = fetchFromGitLab {
>      owner = "timvisee";
>      repo = "ffsend";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
