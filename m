From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: default EASYRSA_OPENSSL; add installCheckPhase
Date: Mon, 26 Feb 2024 19:05:19 +0000
Message-ID: <291470.rc1503155580@nixpkgs.nixlore.dev>
In-Reply-To: <291470.rc1502996360@nixpkgs.nixlore.dev>
References: <291470@nixpkgs.nixlore.dev> <291470.rc1502996360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291470#discussion_r1503155580
X-GitHub-Login: kirillrdy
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

also since version changed. shouldnt hash be updated ?
