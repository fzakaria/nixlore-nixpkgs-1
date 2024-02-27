From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: default EASYRSA_OPENSSL; add installCheckPhase
Date: Tue, 27 Feb 2024 12:20:21 +0000
Message-ID: <291470.rc1504137315@nixpkgs.nixlore.dev>
In-Reply-To: <291470.rc1502996360@nixpkgs.nixlore.dev>
References: <291470@nixpkgs.nixlore.dev> <291470.rc1502996360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291470#discussion_r1504137315
X-GitHub-Login: SuperSandro2000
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

That's even more important and I totally missed that
