From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-nvim: init at 2025-07-13
Date: Sun, 13 Jul 2025 19:02:55 +0000
Message-ID: <424866.rc2203495536@nixpkgs.nixlore.dev>
In-Reply-To: <424866.patch.73cc930799a8@nixpkgs.nixlore.dev>
References: <424866@nixpkgs.nixlore.dev> <424866.patch.73cc930799a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424866#discussion_r2203495536
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1004,6 +1004,25 @@ in
> [...]
> +      hash = "sha256-/XIjqQr9loWVTXZDaZx2bSQgco46z7yam50dCnM5p1U=";
> +    };
> +
> +    meta = {
> +      homepage = "https://github.com/aserowy/tmux.nvim";
> +      description = "tmux integration for nvim features pane movement and resizing from within nvim";
> +      license = lib.licenses.mit;
> +      platforms = lib.platforms.unix;

Add yourself (and/or, optionally, another willing person) to maintainers
