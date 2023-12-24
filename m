From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Sun, 24 Dec 2023 13:45:39 +0000
Message-ID: <276032.rc1435828595@nixpkgs.nixlore.dev>
In-Reply-To: <276032.rc1435698389@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.rc1435698389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435828595
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
> -  version = "0.2.3";
> +  name = "tmux-sessionizer";
> +  version = "0.3.0";
> +  mainProgram = "tms";
> +
> +in rustPlatform.buildRustPackage {
> +  pname = name;
> +  inherit version;

Done :smile: 

Let's hope there's not too many more requests, because interactive staging is a bit of a pain with this PR...
