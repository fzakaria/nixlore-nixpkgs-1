From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.rose-pine: init at unstable-2024-01-08
Date: Tue, 30 Jan 2024 07:50:00 +0000
Message-ID: <282379.rc1470721300@nixpkgs.nixlore.dev>
In-Reply-To: <282379.rc1469727554@nixpkgs.nixlore.dev>
References: <282379@nixpkgs.nixlore.dev> <282379.rc1469727554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282379#discussion_r1470721300
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -534,6 +534,24 @@ in rec {
>      };
>    };
>  
> +  rose-pine = mkTmuxPlugin {
> +    pluginName = "rose-pine";
> +    version = "unstable-2024-01-08";
> +    rtpFilePath = "rose-pine.tmux";

Yes, otherwise we get `rose_pine.tmux` which doesn't exist.
