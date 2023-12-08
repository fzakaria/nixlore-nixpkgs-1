From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: init at unstable-2023-12-03
Date: Fri, 08 Dec 2023 17:24:38 +0000
Message-ID: <272121.rc1420813002@nixpkgs.nixlore.dev>
In-Reply-To: <272121.patch.6d499a262d2a@nixpkgs.nixlore.dev>
References: <272121@nixpkgs.nixlore.dev> <272121.patch.6d499a262d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272121#discussion_r1420813002
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenv
> +, linuxPackages
> +, kernel
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "framework-laptop-kmod ";

```suggestion
  pname = "framework-laptop-kmod";
```
