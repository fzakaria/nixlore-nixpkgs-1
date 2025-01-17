From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 17 Jan 2025 05:12:18 +0000
Message-ID: <369259.rc1919565946@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1919429599@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1919429599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1919565946
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -0,0 +1,15 @@
> +{ buildFHSEnv, umu-launcher-unwrapped }:

Needed for passing graphics and [fixing a cursor issue](https://github.com/Open-Wine-Components/umu-launcher/issues/323). Graphics is needed for dxvk-nvapi to work

https://github.com/NixOS/nixpkgs/blob/e24b4c09e963677b1beea49d411cd315a024ad3a/nixos/modules/programs/steam.nix#L51-L57
