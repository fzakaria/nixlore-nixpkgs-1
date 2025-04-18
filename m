From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: 20241031.0 -> 20250523.0
Date: Fri, 18 Apr 2025 17:29:31 +0000
Message-ID: <399234.rc2050907308@nixpkgs.nixlore.dev>
In-Reply-To: <399234.rc2050885079@nixpkgs.nixlore.dev>
References: <399234@nixpkgs.nixlore.dev> <399234.rc2050885079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399234#discussion_r2050907308
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -20,15 +20,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "savoirfairelinux";
>      repo = "opendht";
> -    rev = "5237f0a3b3eb8965f294de706ad73596569ae1dd";
> -    hash = "sha256-qErVKyZQR/asJ8qr0sRDaXZ8jUV7RaSLnJka5baWa7Q=";
> +    rev = "2c26030108ede63e74efcc2d9c23ad47fdc8372e";
> +    hash = "sha256-sjcjKj5veWIsO8JR6v17YyHZNB0K60ZAVqNBpin6HfI=";

Ah, I guess I changed the version but forgot to update the hash... Thanks!

In fact, I thought I changed the commit by mistake... The hash is correct.
