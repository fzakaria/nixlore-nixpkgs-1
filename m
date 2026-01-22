From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:10:46 +0000
Message-ID: <387158.rc2717329650@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2280494818@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2280494818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717329650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,37 +3,198 @@
> [...]
> +    monkeysAudio # 10.82 - https://freac.org/patches
> +    mp4v2 # 2.1.3 - https://github.com/enzo1982/mp4v2
> +    mpg123 # 32.9 - https://mpg123.org/download
> +    # musepack # 4.75 - https://files.musepack.net/source
> +    rnnoise # 9acc1e5 - https://codeload.github.com/xiph/rnnoise
> +    rubberband # 1.8.2 - https://breakfastquay.com/files/releases
> +    speex # 1.2.1 - https://ftp.osuosl.org/pub/xiph/releases/speex
> +    wavpack # 5.7.0 -https://www.wavpack.com/

We are not going to maintain this. Please remove it or link it to an upstream document detailing this.
