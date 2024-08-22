From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linearmouse: init at 0.10.0
Date: Thu, 22 Aug 2024 09:26:23 +0000
Message-ID: <336421.rc1726693321@nixpkgs.nixlore.dev>
In-Reply-To: <336421.patch.d3d9607a3e3c@nixpkgs.nixlore.dev>
References: <336421@nixpkgs.nixlore.dev> <336421.patch.d3d9607a3e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336421#discussion_r1726693321
X-GitHub-Login: SuperSandro2000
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

Isn't there a default hook with 7z now?
