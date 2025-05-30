From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 07:18:06 +0000
Message-ID: <409254.rc2115290317@nixpkgs.nixlore.dev>
In-Reply-To: <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2115290317
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nohang/package.nix b/pkgs/by-name/no/nohang/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/hakavlad/nohang";
> +    description = "Sophisticated low memory handler for Linux";
> +    license = with lib.licenses; [ mit ];
> +    mainProgram = "nohang";
> +    platforms = lib.platforms.all;

If it's only designed to work on Linux, then it shouldn't build for all platforms
```suggestion
    platforms = lib.platforms.linux;
```
