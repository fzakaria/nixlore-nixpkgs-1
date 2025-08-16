From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Sat, 16 Aug 2025 16:43:43 +0000
Message-ID: <387158.rc2280501443@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2280495227@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2280495227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2280501443
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,37 +3,198 @@
> [...]
> +  libsamplerate,
> +  libsndfile,
> +  libvorbis,
> +  # mac, # Same APE codec as monkeysAudio ?
> +  monkeysAudio,
> +  mp4v2,
> +  mpg123,
> +  # musepack, # Missing from nixpkgs as of 2025/07/21 ? or libmpcdec ?

Potentially, hence my comment.
