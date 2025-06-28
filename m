From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsend: 0.2.76 -> 0.2.77
Date: Sat, 28 Jun 2025 02:41:13 +0000
Message-ID: <419888.rc2173093558@nixpkgs.nixlore.dev>
In-Reply-To: <419888.patch.e2ddb6372b95@nixpkgs.nixlore.dev>
References: <419888@nixpkgs.nixlore.dev> <419888.patch.e2ddb6372b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419888#discussion_r2173093558
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsend/package.nix b/pkgs/by-name/ff/ffsend/package.nix
> @@ -22,46 +22,24 @@ assert (x11Support && usesX11) -> xclip != null || xsel != null;
> [...]
> -
> -    # Fix seg fault
> +    # https://gitlab.com/timvisee/ffsend/-/merge_requests/44
>      (fetchpatch {
> -      name = "Fix-segfault";
> -      url = "https://github.com/timvisee/ffsend/commit/3c1c2dc28ca1d88c45f87496a7a96052f5c37858.patch";
> -      hash = "sha256-2hWlFXDopNy26Df74nJoB1J8qzPEOpf61wEOEtxOVx8=";
> +      name = "bump-traitobject";

```suggestion
      name = "rust-1.87.0-compat.patch";
```
