From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:15:37 +0000
Message-ID: <272954.rc1425063837@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425063837
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -418,26 +416,26 @@ in rec {
> [...]
>      };
>    };
>  
>    onedark-theme = mkTmuxPlugin {
>      pluginName = "onedark-theme";
>      rtpFilePath = "tmux-onedark-theme.tmux";
> -    version = "unstable-2020-06-07";
> +    version = "unstable-2020-02-25";

This looks like a slip, considering the jump backwards in time.
