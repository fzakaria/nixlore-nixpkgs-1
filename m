From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-nvim: init at 2025-07-13
Date: Sun, 13 Jul 2025 18:06:31 +0000
Message-ID: <424866.rc2203481995@nixpkgs.nixlore.dev>
In-Reply-To: <424866.patch.73cc930799a8@nixpkgs.nixlore.dev>
References: <424866@nixpkgs.nixlore.dev> <424866.patch.73cc930799a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424866#discussion_r2203481995
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1004,6 +1004,25 @@ in
> [...]
> +    src = fetchFromGitHub {
> +      owner = "aserowy";
> +      repo = "tmux.nvim";
> +      rev = "2c1c3be0ef287073cef963f2aefa31a15c8b9cd8";
> +      hash = "sha256-/XIjqQr9loWVTXZDaZx2bSQgco46z7yam50dCnM5p1U=";
> +    };
> +
> +    meta = with lib; {

Remove with lib; as it increases eval times.
