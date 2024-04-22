From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Mon, 22 Apr 2024 23:05:15 +0000
Message-ID: <303872.rc1575446722@nixpkgs.nixlore.dev>
In-Reply-To: <303872.patch.8e7e18e16105@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.patch.8e7e18e16105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1575446722
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libsearpc
> +    libselinux
> +    libuuid # Satisfies the 'mount' package requirement. Contains 'mount.pc'
> +    pcre
> +    libtool
> +    libevent
> +    sqlite
> +    openssl.dev

```suggestion
    openssl
```

`.dev` should be implied
