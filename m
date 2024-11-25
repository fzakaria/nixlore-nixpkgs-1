From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-powerline: init at 3.0.0
Date: Mon, 25 Nov 2024 20:28:17 +0000
Message-ID: <356160.rc1857305579@nixpkgs.nixlore.dev>
In-Reply-To: <356160.patch.b2e4b6b22e36@nixpkgs.nixlore.dev>
References: <356160@nixpkgs.nixlore.dev> <356160.patch.b2e4b6b22e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356160#discussion_r1857305579
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -772,6 +772,26 @@ in rec {
> [...]
> +      repo = "tmux-powerline";
> +      rev = "2480e5531e0027e49a90eaf540f973e624443937";
> +      hash = "sha256-25uG7OI8OHkdZ3GrTxG1ETNeDtW1K+sHu2DfJtVHVbk=";
> +    };
> +    rtpFilePath = "main.tmux";
> +    meta = {
> +      homepage = "https://github.com/erikw/tmux-powerline";
> +      description = "Use fzf to manage your tmux work environment! ";

This description does not look related to the package.
