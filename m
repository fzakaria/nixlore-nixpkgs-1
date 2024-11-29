From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vapoursynth: fix darwin build
Date: Fri, 29 Nov 2024 09:39:43 +0000
Message-ID: <359263.rc1863238492@nixpkgs.nixlore.dev>
In-Reply-To: <359263.patch.16e096e34e0e@nixpkgs.nixlore.dev>
References: <359263@nixpkgs.nixlore.dev> <359263.patch.16e096e34e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359263#discussion_r1863238492
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-znedi3/package.nix b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -D -t $out/lib/vapoursynth vsznedi3${stdenv.hostPlatform.extensions.sharedLibrary}

Is it `.so` instead of `.dylib` even on darwin?
