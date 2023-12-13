From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:22:08 +0000
Message-ID: <272954.rc1425071876@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425071876
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -547,23 +545,23 @@ in rec {
> [...]
> +      sha256 = "1nzb3q7lrl3adywsbxf0w4rsxv97qzlnjh96wgq3b3gfwaz0sbw8";
>      };
>    };
>  
>    sidebar = mkTmuxPlugin {
>      pluginName = "sidebar";
> -    version = "unstable-2018-11-30";
> +    version = "unstable-2022-12-08";

https://github.com/tmux-plugins/tmux-sidebar/tags

```suggestion
    version = "0.7.0-unstable-2022-12-08";
```
