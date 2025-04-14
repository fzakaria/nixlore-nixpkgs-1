From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moshi: init at 0.2.3
Date: Mon, 14 Apr 2025 17:13:55 +0000
Message-ID: <343021.rc2042581445@nixpkgs.nixlore.dev>
In-Reply-To: <343021.rc2042565016@nixpkgs.nixlore.dev>
References: <343021@nixpkgs.nixlore.dev> <343021.rc2042565016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343021#discussion_r2042581445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      sentencepiece
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      alsa-lib
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.AudioUnit
> +      darwin.apple_sdk.frameworks.CoreAudio

I simply forgot to remove them. They are gone now.
