From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpicker: 0.2.0 -> 0.3.0
Date: Wed, 12 Jun 2024 12:25:48 +0000
Message-ID: <319229.rc1636368411@nixpkgs.nixlore.dev>
In-Reply-To: <319229.patch.d6fdae54872a@nixpkgs.nixlore.dev>
References: <319229@nixpkgs.nixlore.dev> <319229.patch.d6fdae54872a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319229#discussion_r1636368411
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
> @@ -24,20 +24,19 @@
> [...]
> +    hash = "sha256-BYQF1zM6bJ44ag9FJ0aTSkhOTY9U7uRdp3SmRCs5fJM=";
>    };
>  
>    cmakeBuildType = if debug then "Debug" else "Release";
>  
>    nativeBuildInputs = [
>      cmake
> -    ninja

I'd recommend leaving ninja here, as upstream build instructions recommend building with Ninja, and we don't want to diverge too much.
