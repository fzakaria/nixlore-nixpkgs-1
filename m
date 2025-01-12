From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: 2.8.1 -> 3.0.2
Date: Sun, 12 Jan 2025 20:49:48 +0000
Message-ID: <367595.rc1912534278@nixpkgs.nixlore.dev>
In-Reply-To: <367595.patch.b452638f9063@nixpkgs.nixlore.dev>
References: <367595@nixpkgs.nixlore.dev> <367595.patch.b452638f9063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367595#discussion_r1912534278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resilio-sync/package.nix b/pkgs/by-name/re/resilio-sync/package.nix
> @@ -8,33 +8,26 @@
> [...]
>          url = "https://download-cdn.resilio.com/${version}/linux/x64/0/resilio-sync_x64.tar.gz";
> -        sha256 = "sha256-XrfE2frDxOS32MzO7gpJEsMd0WY+b7TS0h/H94M7Py4=";
> -      };
> -
> -      i686-linux = fetchurl {
> -        url = "https://download-cdn.resilio.com/${version}/linux/i386/0/resilio-sync_i386.tar.gz";
> -        sha256 = "sha256-tWwb9DHLlXeyimzyo/yxVKqlkP3jlAxT2Yzs6h2bIgs=";
> +        sha256 = "sha256-WJi9KVGqI0oAaBaldcVGuQmyXuqaCFFm9VyI6PB4CkA=";

We should use hash here instead
