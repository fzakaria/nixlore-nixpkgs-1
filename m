From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 18 Feb 2024 09:04:24 +0000
Message-ID: <288841.rc1493694336@nixpkgs.nixlore.dev>
In-Reply-To: <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493694336
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
> @@ -0,0 +1,114 @@
> [...]
> +let
> +  cimgui-src = fetchFromGitHub {
> +    owner = "Inochi2D";
> +    repo = "cimgui";
> +    rev = "49bb5ce65f7d5eeab7861d8ffd5aa2a58ca8f08c";
> +    hash = "sha256-XcnZbIjwq7vmYBnMAs+cEpJL8HB8wrL098FXGxC+diA=";
> +    fetchSubmodules = true;
> +  };

You mentioned this was included as a git submodule in the other projects. Is it not possible to simply use fetchSubmodules there aswell?
