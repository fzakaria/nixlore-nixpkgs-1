From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.minimal-tmux-status: init at 0-unstable-2025-06-04
Date: Thu, 26 Jun 2025 16:30:29 +0000
Message-ID: <420215.rc2169454582@nixpkgs.nixlore.dev>
In-Reply-To: <420215.patch.e5eda90da8e8@nixpkgs.nixlore.dev>
References: <420215@nixpkgs.nixlore.dev> <420215.patch.e5eda90da8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420215#discussion_r2169454582
X-GitHub-Login: ethancedwards8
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

this needs to be an unstable version as you are using rev instead of a tag
