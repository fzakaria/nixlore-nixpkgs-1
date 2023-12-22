From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Fri, 22 Dec 2023 15:06:49 +0000
Message-ID: <276032.rc1435145005@nixpkgs.nixlore.dev>
In-Reply-To: <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435145005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
> +, tmux-sessionizer
> +}: let
>  
> -rustPlatform.buildRustPackage rec {
> -  pname = "tmux-sessionizer";
> -  version = "0.2.3";
> +  name = "tmux-sessionizer";
> +  version = "0.3.0";

Don't specify the version number multiple times
```suggestion
  inherit version;
```
