From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:17:33 +0000
Message-ID: <272954.rc1425066233@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425066233
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -50,22 +50,20 @@ let
> [...]
> +      sha256 = "1gx5f6qylzcqn6y3i1l92j277rqjrin7kn86njvn174d32wi78y8";
>      };
>    };
>  
>    better-mouse-mode = mkTmuxPlugin {
>      pluginName = "better-mouse-mode";
> -    version = "unstable-2021-08-02";
> +    version = "unstable-2017-10-16";

Why does it jump from 2021 to 2017?
