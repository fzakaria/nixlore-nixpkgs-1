From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linearmouse: init at 0.10.0
Date: Fri, 23 Aug 2024 01:33:09 +0000
Message-ID: <336421.rc1728106994@nixpkgs.nixlore.dev>
In-Reply-To: <336421.rc1726693321@nixpkgs.nixlore.dev>
References: <336421@nixpkgs.nixlore.dev> <336421.rc1726693321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336421#discussion_r1728106994
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      /usr/bin/hdiutil detach $mnt -force
> +      rm -rf $mnt
> +    }
> +    trap finish EXIT
> +
> +    /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $src
> +    cp -a $mnt/LinearMouse.app $PWD/
> +  '';

@SuperSandro2000 i cannot find .app file while using 7z, i just got 4.arm64 and 4.x64 file. And if i use undmg i got `error: only HFS file systems are supported.`. What should i do here?
