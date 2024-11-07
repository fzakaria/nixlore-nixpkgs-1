From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 12:40:59 +0000
Message-ID: <354161.rc1832616233@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832505261@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832505261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832616233
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  xkeyboard_config,
> +  perl,
> +  libcxx,
> +  autoPatchelfHook,
> +}:
> +
> +let
> +  arch = "amd64";

I just retained this from the original drv as I didn't have a strong opinion on this and saw it as fine as is.
