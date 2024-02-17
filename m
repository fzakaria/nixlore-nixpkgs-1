From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: 2.5.1 -> 3.0.0
Date: Sat, 17 Feb 2024 21:08:46 +0000
Message-ID: <286523.rc1493404146@nixpkgs.nixlore.dev>
In-Reply-To: <286523.rc1493382008@nixpkgs.nixlore.dev>
References: <286523@nixpkgs.nixlore.dev> <286523.rc1493382008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286523#discussion_r1493404146
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
> @@ -1,44 +1,42 @@
> [...]
> +  src = "${fetchFromGitHub {
>      owner = "knadh";
>      repo = "listmonk";
>      rev = "v${version}";
> -    sha256 = "sha256-gCnIblc83CmG1auvYYxqW/xBl6Oy1KHGkqSY/3yIm3I=";
> -  };
> +    sha256 = "sha256-Bd8Wl0sXGor0wtibbuOZVv3r5tPYELRnZnx30GpuaUA=";
> +  }}/frontend";

it does not correctly set the cwd. I've cleaned it by using the src of the default.nix
