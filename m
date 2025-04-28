From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: working build for aarch64-linux
Date: Mon, 28 Apr 2025 19:40:59 +0000
Message-ID: <402449.rc2064398415@nixpkgs.nixlore.dev>
In-Reply-To: <402449.rc2062998708@nixpkgs.nixlore.dev>
References: <402449@nixpkgs.nixlore.dev> <402449.rc2062998708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402449#discussion_r2064398415
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
> @@ -59,7 +65,7 @@ buildNpmPackage rec {
>        $out/share/applications \
>        $out/share/icons/hicolor/512x512/apps
>  
> -    readonly dist=release/linux-unpacked
> +    readonly dist=${dist_path}

The glob worked locally for me :+1:
