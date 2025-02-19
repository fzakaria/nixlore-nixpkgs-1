From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.19.2 -> 4.22.2
Date: Wed, 19 Feb 2025 18:33:52 +0000
Message-ID: <382863.rc1962186839@nixpkgs.nixlore.dev>
In-Reply-To: <382863.rc1960136016@nixpkgs.nixlore.dev>
References: <382863@nixpkgs.nixlore.dev> <382863.rc1960136016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382863#discussion_r1962186839
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "lego";
> -  version = "4.19.2";
> +  version = "4.22.2";
>  
>    src = fetchFromGitHub {
>      owner = "go-acme";
>      repo = pname;
>      rev = "v${version}";

Added the change :)
