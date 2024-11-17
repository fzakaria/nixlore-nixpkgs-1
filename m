From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tmuxPlugins.tmux-window-name: init at unstable
Date: Sun, 17 Nov 2024 16:33:05 +0000
Message-ID: <296174.rc1845518601@nixpkgs.nixlore.dev>
In-Reply-To: <296174.patch.5a607ffd37d8@nixpkgs.nixlore.dev>
References: <296174@nixpkgs.nixlore.dev> <296174.patch.5a607ffd37d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296174#discussion_r1845518601
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -819,6 +819,46 @@ in rec {
> [...]
> +      done
> +    '';
> +    meta = with lib; {
> +      homepage = "https://github.com/ofirgall/tmux-window-name";
> +      description = "A plugin to name your tmux windows smartly, like IDE's";
> +      license = licenses.mit;
> +      platforms = platforms.unix;
> +      maintainers = with maintainers; [ ndom91 ];

You also need to add yourself to maintainer-list.nix
