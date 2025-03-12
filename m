From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Wed, 12 Mar 2025 00:53:41 +0000
Message-ID: <389124.rc1990365055@nixpkgs.nixlore.dev>
In-Reply-To: <389124.patch.eb7252932ad4@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev> <389124.patch.eb7252932ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#discussion_r1990365055
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quirc/package.nix b/pkgs/by-name/qu/quirc/package.nix
> @@ -56,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>          hash = "sha256-WLQK7vy34VmgJzppTnRjAcZoSGWVaXQSaGq9An8W0rw=";
>        })
>      ]
> -    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
> +    ++ lib.optionals (!withDemos) [
>        # Disable building of linux-only demos on non-linux systems

Comment is no longer accurate.
