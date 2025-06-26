From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.minimal-tmux-status: init at 0-unstable-2025-06-04
Date: Thu, 26 Jun 2025 20:23:55 +0000
Message-ID: <420215.rc2169924602@nixpkgs.nixlore.dev>
In-Reply-To: <420215.rc2169454582@nixpkgs.nixlore.dev>
References: <420215@nixpkgs.nixlore.dev> <420215.rc2169454582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420215#discussion_r2169924602
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -408,6 +408,31 @@ in
>      };
>    };
>  
> +  minimal-tmux-status = mkTmuxPlugin {
> +    pluginName = "minimal-tmux-status";
> +    rtpFilePath = "minimal.tmux";
> +    version = "1.0";

changed version string to `2025-06-04`.
