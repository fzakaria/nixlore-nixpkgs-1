From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.5 -> 5.1.6
Date: Sun, 07 Jan 2024 04:41:54 +0000
Message-ID: <279288.rc1443906108@nixpkgs.nixlore.dev>
In-Reply-To: <279288.patch.13b953b1d8ad@nixpkgs.nixlore.dev>
References: <279288@nixpkgs.nixlore.dev> <279288.patch.13b953b1d8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279288#discussion_r1443906108
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -31,13 +31,13 @@ in
> [...]
>      owner = "fcitx";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-DrgZlj3SUR1lFVvDXoCKvil22YRW6YJkGwihdGdWaHM=";
> +    sha256 = "sha256-z+udRjvAZbnu6EcvvdaFVCr0OKLxFBJbgoYpH9QjrDI=";
>    };
>  
>    cmakeFlags = [

`USE_WEBKIT` is now off by default.
