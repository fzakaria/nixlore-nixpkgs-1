From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Wed, 06 Nov 2024 14:28:40 +0000
Message-ID: <343755.rc1831115090@nixpkgs.nixlore.dev>
In-Reply-To: <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1831115090
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -771,6 +771,43 @@ in rec {
>      };
>    };
>  
> + tmux-sessionx = mkTmuxPlugin {
> +    pluginName = "sessionx";
> +    version = "unstable-2024-09-22";

```suggestion
    version = "0-unstable-2024-09-22";
```
