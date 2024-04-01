From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: unstable-2023-12-03 -> 0-unstable-2024-01-02
Date: Mon, 01 Apr 2024 22:07:25 +0000
Message-ID: <300781.rc1546902568@nixpkgs.nixlore.dev>
In-Reply-To: <300781.patch.277ec9238bb4@nixpkgs.nixlore.dev>
References: <300781@nixpkgs.nixlore.dev> <300781.patch.277ec9238bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300781#discussion_r1546902568
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "framework-laptop-kmod";
> -  version = "unstable-2023-12-03";
> +  version = "unstable-20240102";

```suggestion
  version = "0-unstable-2024-01-02";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
