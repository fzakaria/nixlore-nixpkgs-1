From: "jbbjarnason" <jbbjarnason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Tue, 07 Jan 2025 11:10:46 +0000
Message-ID: <371419.rc1905295351@nixpkgs.nixlore.dev>
In-Reply-To: <371419.rc1904164633@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.rc1904164633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1905295351
X-GitHub-Login: jbbjarnason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    cd ..
> +
> +    echo "=== Building tray ==="
> +    cd tray
> +    make clean
> +    make zt_lib
> +    cd ..
> +  '';

great suggestion, I have splitted those up.
