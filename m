From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: 0.3 -> 0.3-unstable-2024-03-16
Date: Sat, 16 Mar 2024 22:36:07 +0000
Message-ID: <296470.rc1527309662@nixpkgs.nixlore.dev>
In-Reply-To: <296470.rc1527284002@nixpkgs.nixlore.dev>
References: <296470@nixpkgs.nixlore.dev> <296470.rc1527284002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296470#discussion_r1527309662
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -45,4 +36,3 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>    };
>  }
> -

Your previous commit was removing the last line. That's the reason why I asked you to revert the changes.
