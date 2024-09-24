From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Tue, 24 Sep 2024 15:32:06 +0000
Message-ID: <343755.rc1773598026@nixpkgs.nixlore.dev>
In-Reply-To: <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1773598026
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -771,6 +771,43 @@ in rec {
> [...]
> +        --prefix PATH : ${with pkgs; lib.makeBinPath [ coreutils gnugrep gnused ]}
> +    '';
> +    meta = {
> +      description = "A Tmux session manager, with preview, fuzzy finding, and MORE";
> +      homepage = "https://github.com/omerxx/tmux-sessionx";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.all;
> +    };

You need to add yourself to the maintainer list. If you are a first-time contributor, you also need to add your information to `maintainers/maintainer-list.nix`. (ref: https://github.com/NixOS/nixpkgs/pull/301730/commits/5d18e249abf573e3f88eab63be35b870f287e25f)
