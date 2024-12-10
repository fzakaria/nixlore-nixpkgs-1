From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.26.2 -> 1.27.0
Date: Tue, 10 Dec 2024 05:04:01 +0000
Message-ID: <358633.rc1877315312@nixpkgs.nixlore.dev>
In-Reply-To: <358633.patch.1d5d531429ad@nixpkgs.nixlore.dev>
References: <358633@nixpkgs.nixlore.dev> <358633.patch.1d5d531429ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358633#discussion_r1877315312
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -31,6 +31,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      name = "libinput-1.27-p1.patch";
> +      url = "https://github.com/swaywm/sway/commit/c8ea30122a0346ebf9959db194a78c8f677b2e0d.patch";
> +      hash = "sha256-lA+oL1vqGQOm7K+AthzHYBzmOALrDgxzX/5Dx7naq84=";
> +    })
> +    (fetchpatch {
> +      name = "libinput-1.27-p2.patch";
> +      url = "https://github.com/swaywm/sway/commit/89723602d684f07885f29ce2606418f331185f38.patch";

```suggestion
      url = "https://github.com/swaywm/sway/commit/e2409aa49611bee1e1b99033461bfab0a7550c48.patch";
```
