From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Wed, 13 Nov 2024 21:10:05 +0000
Message-ID: <342877.rc1841164102@nixpkgs.nixlore.dev>
In-Reply-To: <342877.patch.b5711fd002a7@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.patch.b5711fd002a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1841164102
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  libcpr,
> +  libloot,
> +  pugixml,
> +
> +  libsForQt5,
> +
> +  withUnrar ? true,
> +  unrar, # has an unfree license

Thoughts on defaulting to true vs false?

Having unrar enabled by default means we have full functionality, but need to set allowUnfree in order to use the package :thinking:
