From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpine-make-rootfs: init
Date: Wed, 18 Oct 2023 19:21:48 +0000
Message-ID: <261828.rc1364411808@nixpkgs.nixlore.dev>
In-Reply-To: <261828.patch.6e1ab5722448@nixpkgs.nixlore.dev>
References: <261828@nixpkgs.nixlore.dev> <261828.patch.6e1ab5722448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261828#discussion_r1364411808
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpine-make-rootfs/package.nix b/pkgs/by-name/al/alpine-make-rootfs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alpinelinux/alpine-make-rootfs";
> +    description = "Make customized Alpine Linux rootfs (base image) for containers";
> +    maintainers = with maintainers; [ danielsidhion ];
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```

LGTM otherwise.
