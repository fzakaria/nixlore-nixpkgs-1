From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seabios: 1.16.2 -> 1.16.3 (plus misc updates)
Date: Sun, 10 Dec 2023 19:03:10 +0000
Message-ID: <271008.rc1421800660@nixpkgs.nixlore.dev>
In-Reply-To: <271008.rc1421797007@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev> <271008.rc1421797007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008#discussion_r1421800660
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      SeaBIOS is an open source implementation of a 16bit x86 BIOS.
> +      It can run in an emulator or it can run natively on x86 hardware with the
> +      use of coreboot.
> +    '';
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    platforms = with lib.platforms;
> +      lib.intersectLists (unix) (x86);

I don't know about them. I have seen them once while reviewing some code from Alyssais, but I didn't understand.
