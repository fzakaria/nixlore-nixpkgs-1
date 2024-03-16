From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: 0.3 -> 0.3-unstable-2024-03-16
Date: Sat, 16 Mar 2024 21:42:29 +0000
Message-ID: <296470.rc1527284002@nixpkgs.nixlore.dev>
In-Reply-To: <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
References: <296470@nixpkgs.nixlore.dev> <296470.patch.143bb150359e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296470#discussion_r1527284002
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

Unrelated changes, please revert.
