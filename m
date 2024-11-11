From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.drms: fix build
Date: Mon, 11 Nov 2024 07:27:11 +0000
Message-ID: <354984.rc1836065414@nixpkgs.nixlore.dev>
In-Reply-To: <354984.rc1836064327@nixpkgs.nixlore.dev>
References: <354984@nixpkgs.nixlore.dev> <354984.rc1836064327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354984#discussion_r1836065414
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drms/default.nix b/pkgs/development/python-modules/drms/default.nix
> @@ -44,16 +44,19 @@ buildPythonPackage rec {
>      pytest-doctestplus
>    ];
>  
> -  disabledTests = [ "test_query_hexadecimal_strings" ];
> +  disabledTests = [
> +    "test_query_hexadecimal_strings"

It was disabled before.

![image](https://github.com/user-attachments/assets/5c60a8f2-a378-417c-989e-17a33e41dd48)


UPD: It need network too.

@natsukium
