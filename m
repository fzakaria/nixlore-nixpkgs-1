From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 04:08:20 +0000
Message-ID: <278750.rc1452906427@nixpkgs.nixlore.dev>
In-Reply-To: <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1452906427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
> +
> +  preConfigure = ''
> +    ./bootstrap
> +  '';
> +
> +  configureFlags = [
> +    "--with-pic"

```suggestion
    "--with-pic"
    "CXXFLAGS=-std=c++14"
```
