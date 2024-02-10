From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06
Date: Sat, 10 Feb 2024 10:13:55 +0000
Message-ID: <287038.rc1485044430@nixpkgs.nixlore.dev>
In-Reply-To: <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
References: <287038@nixpkgs.nixlore.dev> <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287038#discussion_r1485044430
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -10,7 +10,7 @@
>  }: let
>  
>    name = "tmux-sessionizer";
> -  version = "0.3.2";
> +  version = "0.4.1";

Not sure this is OK, since formally 0.4.1 is not released yet.
