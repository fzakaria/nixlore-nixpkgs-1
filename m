From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Mon, 06 Jan 2025 17:35:22 +0000
Message-ID: <370949.rc1904443474@nixpkgs.nixlore.dev>
In-Reply-To: <370949.rc1903505092@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.rc1903505092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1904443474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -53,16 +53,20 @@ assert withNetworking -> curl != null && openssl != null;
> [...]
> -  version = "1.8.8";
> +  version = "1.8.9";
>    pname = "uim";
>  
>    src = fetchFromGitHub {
>      owner = "uim";
>      repo = "uim";
> -    rev = "2c0958c9c505a87e70e344c2192e2e5123c71ea5";

> rev -> tag

Is this new ever since https://github.com/NixOS/nixpkgs/pull/368177 ? How come that PR didn't change `uim`?
