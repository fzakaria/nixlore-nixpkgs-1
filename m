From: "qdlmcfresh" <qdlmcfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 01 Nov 2023 21:01:54 +0000
Message-ID: <264410.rc1379329231@nixpkgs.nixlore.dev>
In-Reply-To: <264410.rc1379284371@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.rc1379284371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1379329231
X-GitHub-Login: qdlmcfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  passthru.driverPath = "/lib/libfprint-2/tod-1";
> +
> +  meta = with lib; {
> +    description = "Elan(04f3:0c4b) driver module for libfprint-2-tod Touch OEM Driver";
> +    homepage = "https://support.lenovo.com/us/en/downloads/ds560939-elan-fingerprint-driver-for-ubuntu-2204-thinkpad-e14-gen-4-e15-gen-4";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

by the way: whats "the way" to incorporate the changes you guys suggest? just squash everything on the first commit and force push as i did or is there a better way?
