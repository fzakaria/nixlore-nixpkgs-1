From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-connections: 47.0 -> 47.2.1
Date: Mon, 03 Feb 2025 13:35:22 +0000
Message-ID: <378704.rc1939388235@nixpkgs.nixlore.dev>
In-Reply-To: <378704.patch.0589687252a9@nixpkgs.nixlore.dev>
References: <378704@nixpkgs.nixlore.dev> <378704.patch.0589687252a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378704#discussion_r1939388235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-connections/package.nix b/pkgs/by-name/gn/gnome-connections/package.nix
> @@ -51,10 +54,6 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  passthru = {
> -    updateScript = gnome.updateScript { packageName = "gnome-connections"; };
> -  };
> -
>    meta = with lib; {
>      homepage = "https://gitlab.gnome.org/GNOME/connections";

The repo was renamed.
