From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sat, 06 Jul 2024 08:21:58 +0000
Message-ID: <324637.rc1667328690@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667328690
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL
> +    stdenv.cc.cc.libgcc
> +  ];

```suggestion
    libX11
    libXcursor
    libXi
  ];
```

(and also the parameter list above)

These libraries are required for surfer to work on Xorg
