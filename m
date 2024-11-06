From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Wed, 06 Nov 2024 14:28:26 +0000
Message-ID: <343755.rc1831114644@nixpkgs.nixlore.dev>
In-Reply-To: <343755.rc1773598026@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.rc1773598026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1831114644
X-GitHub-Login: Aleksanaa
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

No, they mean you have to add `maintainers = with lib.maintainers; [ okwilkins ];`
