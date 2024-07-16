From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: reinit at 0.10.2
Date: Tue, 16 Jul 2024 13:36:41 +0000
Message-ID: <327512.rc1679413809@nixpkgs.nixlore.dev>
In-Reply-To: <327512.rc1679348755@nixpkgs.nixlore.dev>
References: <327512@nixpkgs.nixlore.dev> <327512.rc1679348755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327512#discussion_r1679413809
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprspace/package.nix b/pkgs/by-name/hy/hyprspace/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +        nix eval .#hyprspace.version --raw
> +       )#vendor"
> +      )/schema/config_generated.go" \
> +    > pkgs/by-name/hy/hyprspace/config_generated.go
> +  '';
> +
> +  meta = {
> +    description = "A Lightweight VPN Built on top of Libp2p for Truly Distributed Networks.";

Bald frog
