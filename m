From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 11:11:21 +0000
Message-ID: <352502.rc1824278861@nixpkgs.nixlore.dev>
In-Reply-To: <352502.rc1824207436@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.rc1824207436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r1824278861
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4-macos-bin/package.nix b/pkgs/by-name/tr/transmission_4-macos-bin/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    license = with licenses; [
> +      gpl2Plus
> +      mit
> +    ];
> +    maintainers = with maintainers; [ fbettag ];
> +    platforms = platforms.darwin;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };

oh wow, this is nice! will be done
