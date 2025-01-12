From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Sun, 12 Jan 2025 20:49:34 +0000
Message-ID: <371419.rc1912534243@nixpkgs.nixlore.dev>
In-Reply-To: <371419.rc1904163986@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.rc1904163986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1912534243
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    make clean
> +    make zt_lib
> +    cd ..
> +  '';
> +
> +  buildPhase = ''
> +    cargo build --release
> +  '';

Yes, `cargoBuildFlags`.
