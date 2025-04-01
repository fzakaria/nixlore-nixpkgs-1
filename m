From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: 0.47.0-1 -> hl0.48.0
Date: Tue, 01 Apr 2025 16:14:50 +0000
Message-ID: <395130.rc2023175076@nixpkgs.nixlore.dev>
In-Reply-To: <395130.patch.1d4125f99a2b@nixpkgs.nixlore.dev>
References: <395130@nixpkgs.nixlore.dev> <395130.patch.1d4125f99a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395130#discussion_r2023175076
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "hl0.48.0";
>  
>    src = fetchFromGitHub {
>      owner = "outfoxxed";
>      repo = "hy3";
> -    rev = "refs/tags/hl${version}";
> -    hash = "sha256-fkYjCOyZ9z3mjId/RrXH5FjML7ULFyCNv1EQXhv0Kgo=";
> +    tag = version;

`tag = "hl${version}";`
