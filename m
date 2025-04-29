From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 13:18:54 +0000
Message-ID: <402787.rc2066373303@nixpkgs.nixlore.dev>
In-Reply-To: <402787.r2803441181@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.r2803441181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066373303
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_2/package.nix b/pkgs/by-name/we/webrtc-audio-processing_2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +          ++ platforms.power
> +          ++ platforms.riscv
> +          ++ platforms.x86
> +          ++ platforms.loongarch64
> +        );
> +    # BE platforms are unsupported
> +    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
> +    badPlatforms = platforms.bigEndian;

Would you be willing to add yourself as a maintainer? It would be much appreciated!
