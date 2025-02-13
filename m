From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2024.12.16 -> 2025.01.13
Date: Thu, 13 Feb 2025 17:53:42 +0000
Message-ID: <381254.rc1954970524@nixpkgs.nixlore.dev>
In-Reply-To: <381254.patch.2f705bc10e67@nixpkgs.nixlore.dev>
References: <381254@nixpkgs.nixlore.dev> <381254.patch.2f705bc10e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381254#discussion_r1954970524
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -357,7 +357,7 @@ with pkgs;
>    };
>  
>    vcpkg-tool = callPackage ../by-name/vc/vcpkg-tool/package.nix {
> -    fmt = fmt_10;
> +    fmt = fmt_11;

Could remove `vcpkg-tool` from `all-packages.nix` and use `fmt_11` in `package.nix` instead
