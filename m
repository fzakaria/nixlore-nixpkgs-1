From: "vigneshpai2003" <vigneshpai2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riseup-vpn: 0.21.11 -> 0.24.8
Date: Thu, 26 Sep 2024 09:38:00 +0000
Message-ID: <344549.rc1776727736@nixpkgs.nixlore.dev>
In-Reply-To: <344549.rc1776427859@nixpkgs.nixlore.dev>
References: <344549@nixpkgs.nixlore.dev> <344549.rc1776427859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344549#discussion_r1776727736
X-GitHub-Login: vigneshpai2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -13,32 +13,29 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "0xacab.org";
>      owner = "leap";
>      repo = "bitmask-vpn";
> -    rev = version;
> -    sha256 = "sha256-mhmKG6Exxh64oeeeLezJYWEw61iIHLasHjLomd2L8P4=";
> +    rev = "83f5933c90b0a6532fdcef4ed57056d63c11a769";
> +    sha256 = "sha256-eOd/Yej1iuWxhR/jKrAJ7+Zb2QpXuaVWhV008tKijag=";

Thanks for the suggestion, I have commited the changes
