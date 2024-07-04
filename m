From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:09:59 +0000
Message-ID: <318525.rc1665888129@nixpkgs.nixlore.dev>
In-Reply-To: <318525.rc1637623800@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.rc1637623800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665888129
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,114 @@
> [...]
>    '';
>  
>    postFixup = ''
> -    rm -f $out/bin/clash
> -    ln -sf ${lib.getExe clash-meta} $out/bin/${clash-meta.meta.mainProgram}
> -  '';
> +    ln -sf ${lib.getExe clash-meta} $out/bin/clash-meta
> +    # nixpkgs doesn't have clash-meta-alpha right now.

done.
