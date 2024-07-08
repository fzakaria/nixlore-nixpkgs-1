From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 21:52:20 +0000
Message-ID: <325562.rc1669374642@nixpkgs.nixlore.dev>
In-Reply-To: <325562.patch.a47fc28cdc7d@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.patch.a47fc28cdc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1669374642
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2-bin/package.nix b/pkgs/by-name/pc/pcsx2-bin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    license = with lib.licenses; [
> +      gpl3Plus
> +      lgpl3Plus
> +    ];
> +    mainProgram = "pcsx2-qt";
> +    maintainers = with lib.maintainers; [
> +      hrdinka

@AndersonTorres I think I am the only Darwin maintainer, as @hrdinka  and @GovanifY were on the original Linux derivation when I added Darwin support.

https://github.com/NixOS/nixpkgs/pull/320122/files#diff-fcfb4cc512aebed71f6d491a7b51d67b72d2c7ee4fdfe90dbd97ed6d701742a9L148
