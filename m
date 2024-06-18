From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Tue, 18 Jun 2024 16:18:32 +0000
Message-ID: <317781.rc1644743664@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1644743664
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      mit0
> +    ];
> +    maintainers = with lib.maintainers; [
> +      kiike
> +      imadnyc
> +      jleightcap
> +    ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

I'd guess this also supports other architectures running linux, e.g. mips or riscv
```suggestion
    platforms = lib.platforms.linux;
```
