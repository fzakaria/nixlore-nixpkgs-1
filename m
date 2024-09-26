From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Thu, 26 Sep 2024 19:22:02 +0000
Message-ID: <343755.rc1777625398@nixpkgs.nixlore.dev>
In-Reply-To: <343755.rc1773598026@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.rc1773598026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1777625398
X-GitHub-Login: okwilkins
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

Thanks for the review, I believe I have added everything needed now?
