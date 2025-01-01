From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] treewide/nixos: remove `with lib;` part 10
Date: Wed, 01 Jan 2025 18:00:20 +0000
Message-ID: <369233.rc1900439456@nixpkgs.nixlore.dev>
In-Reply-To: <369233.rc1899886042@nixpkgs.nixlore.dev>
References: <369233@nixpkgs.nixlore.dev> <369233.rc1899886042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369233#discussion_r1900439456
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -5,10 +5,7 @@
>    pkgs,
>    ...
>  }:
> -
>  with builtins;

> BTW this kind of stuff is a breeze to do with a nice LSP

nixd is my cup of tea for this very reason.
