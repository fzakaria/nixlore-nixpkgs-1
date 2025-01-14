From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-which-key: init at 0-unstable-2024-06-08
Date: Tue, 14 Jan 2025 13:43:40 +0000
Message-ID: <372455.rc1914834626@nixpkgs.nixlore.dev>
In-Reply-To: <372455.patch.d5bc05a4c961@nixpkgs.nixlore.dev>
References: <372455@nixpkgs.nixlore.dev> <372455.patch.d5bc05a4c961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372455#discussion_r1914834626
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  mkTmuxPlugin,
> +  fetchFromGitHub,
> +  lib,
> +  check-jsonschema,
> +  python3,
> +  ...

```suggestion
```
