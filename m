From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Sun, 22 Sep 2024 02:06:15 +0000
Message-ID: <313539.rc1769695381@nixpkgs.nixlore.dev>
In-Reply-To: <313539.rc1769554127@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.rc1769554127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1769695381
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -25,7 +25,24 @@ let
>    inspect = import ./inspect.nix { inherit lib; };
>    platforms = import ./platforms.nix { inherit lib; };
>    examples = import ./examples.nix { inherit lib; };
> -  architectures = import ./architectures.nix { inherit lib; };
> +
> +  architectures = throw "lib.systems.architectures was deprecated and replaced via the new cpuModel attribute";

Alright, changed.
