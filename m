From: "RSKYS" <RSKYS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.8.3 -> 7.9.0
Date: Fri, 28 Feb 2025 20:08:32 +0000
Message-ID: <378686.rc1975957085@nixpkgs.nixlore.dev>
In-Reply-To: <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
References: <378686@nixpkgs.nixlore.dev> <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378686#discussion_r1975957085
X-GitHub-Login: RSKYS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -144,9 +138,9 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Linux desktop music player from the future";
>      mainProgram = "tauon";
>      homepage = "https://tauonmusicbox.rocks/";
> -    changelog = "https://github.com/Taiko2k/TauonMusicBox/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/Taiko2k/TauonMusicBox/releases/tag/v${version}";

The `TauonMusicBox` is now `Tauon`, I still have no idea why developer did this, probably doesn't matter in this scope since github redirects it correctly anyway

Edit:
(Sorry, I don't know why it's adjusted incorrectly in this code review)
