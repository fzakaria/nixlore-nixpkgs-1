From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Mon, 06 Apr 2026 18:30:22 +0000
Message-ID: <390356.rc3040999545@nixpkgs.nixlore.dev>
In-Reply-To: <390356.rc3033948987@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.rc3033948987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3040999545
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    maintainers = with lib.maintainers; [ reputable2772 ];
> +    platforms = [
> +      # No aarch64-linux, since upstream does not officially support it.
> +      "x86_64-linux"
> +      # Disable darwin due to daemon networking errors
> +      # "x86_64-darwin"
> +      # "aarch64-darwin"
> +    ];

Added both `binaryNativeCode` (LWJGL Natives are pulled in) and `binaryBytecode`.
