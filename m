From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.6 -> 1.7
Date: Fri, 06 Jun 2025 07:08:37 +0000
Message-ID: <409222.rc2131640240@nixpkgs.nixlore.dev>
In-Reply-To: <409222.patch.cf75508bb1c0@nixpkgs.nixlore.dev>
References: <409222@nixpkgs.nixlore.dev> <409222.patch.cf75508bb1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409222#discussion_r2131640240
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pdd/default.nix b/pkgs/tools/misc/pdd/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -    sha256 = "sha256-Z+jUFu4VvrgWUtkXMkjspcRJ/JG81X9gc2tnDoCdrsk=";
> +    rev = "ced6d1df79571dcb21a4c68970ee612855858db0";
> +    hash = "sha256-yggNdBYIg2nqf5e/pkhKNzoKGR/k1Ny/hWafe3tdqF0=";
>    };
>  
> -  format = "other";
> +  postPatch = ''
> +    patchShebangs auto-completion/zsh/zsh_completion.py

Why this isn't installed afterwards?
