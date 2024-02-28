From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: default EASYRSA_OPENSSL; add installCheckPhase
Date: Wed, 28 Feb 2024 02:58:26 +0000
Message-ID: <291470.rc1505270092@nixpkgs.nixlore.dev>
In-Reply-To: <291470.rc1502996360@nixpkgs.nixlore.dev>
References: <291470@nixpkgs.nixlore.dev> <291470.rc1502996360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291470#discussion_r1505270092
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "3.1.8";
>  
>    src = fetchFromGitHub {
>      owner = "OpenVPN";
>      repo = "easy-rsa";
>      rev = "v${version}";
> -    sha256 = "sha256-zdVcT04nj7eE1a6M7WHeWpwG/TVTwyK+WgD70XwPXfY=";
> +    sha256 = "zdVcT04nj7eE1a6M7WHeWpwG/TVTwyK+WgD70XwPXfY=";

OK, yeah, what happened is I was trying to see if I could add PKCS#11 support to nixpkgs' easyrsa, and tested easyrsa 3.0.8, then realized I ought to update this in nixpkgs too. So version 3.1.8 does not actually exist, and 3.1.7 is the latest. Sorry for the confusion. :sweat_smile:
