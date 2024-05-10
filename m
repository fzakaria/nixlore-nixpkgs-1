From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ps_mem: adopt, 3.13 -> 3.14, migrate to by-name
Date: Fri, 10 May 2024 03:36:18 +0000
Message-ID: <310491.rc1596211964@nixpkgs.nixlore.dev>
In-Reply-To: <310491.rc1596210410@nixpkgs.nixlore.dev>
References: <310491@nixpkgs.nixlore.dev> <310491.rc1596210410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310491#discussion_r1596211964
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps_mem/package.nix b/pkgs/by-name/ps/ps_mem/package.nix
> @@ -1,22 +1,26 @@
> [...]
> +  meta = {
>      description = "A utility to accurately report the in core memory usage for a program";
>      homepage = "https://github.com/pixelb/ps_mem";
> -    license = licenses.lgpl21;
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.lgpl21;
> +    maintainers = with lib.maintainers; [ sigmanicient ];

I feel stupid :sweat_smile:
