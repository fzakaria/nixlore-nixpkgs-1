From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdisk: Modernise, fix build, 0.9 -> 0.10
Date: Mon, 10 Mar 2025 09:51:52 +0000
Message-ID: <388480.rc1986952443@nixpkgs.nixlore.dev>
In-Reply-To: <388480.patch.1bffa075dac8@nixpkgs.nixlore.dev>
References: <388480@nixpkgs.nixlore.dev> <388480.patch.1bffa075dac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388480#discussion_r1986952443
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
> @@ -41,30 +39,30 @@ stdenv.mkDerivation rec {
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
>        sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
>      })
> +
> +    # Fix missing includes on Linux
> +    ./cmdline.patch

@OPNA2608 any chance to upstream ?
