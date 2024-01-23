From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.session-wizard: add at 1.2.0
Date: Tue, 23 Jan 2024 21:13:50 +0000
Message-ID: <282816.rc1464002110@nixpkgs.nixlore.dev>
In-Reply-To: <282816.patch.6d08eea4b959@nixpkgs.nixlore.dev>
References: <282816@nixpkgs.nixlore.dev> <282816.patch.6d08eea4b959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282816#discussion_r1464002110
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -548,6 +548,39 @@ in rec {
>      '';
>    };
>  
> +  session-wizard = mkTmuxPlugin rec {
> +    pluginName = "session-wizard";
> +    # rtpFilePath = "session-wizard.tmux";

Dead code.
