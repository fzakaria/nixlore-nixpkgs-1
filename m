From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monkeysAudio: 10.76 -> 10.81
Date: Sat, 30 Nov 2024 17:58:22 +0000
Message-ID: <360264.rc1864401203@nixpkgs.nixlore.dev>
In-Reply-To: <360264.patch.ddeb99747d98@nixpkgs.nixlore.dev>
References: <360264@nixpkgs.nixlore.dev> <360264.patch.ddeb99747d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360264#discussion_r1864401203
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
> @@ -22,10 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "APE codec and decompressor";
>      platforms = platforms.linux;
>      mainProgram = "mac";
> -    # This is not considered a GPL license, but it seems rather free although
> -    # it's not standard, see a quote of it:
> -    # https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120260551
> -    license = licenses.free;
> +    license = licenses.bsd3;

So they changed their license? Could you reference the upstream change?
