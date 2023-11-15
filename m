From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus: unstable-2022-03-19 -> unstable-2023-09-21
Date: Wed, 15 Nov 2023 16:03:57 +0000
Message-ID: <266311.rc1394422264@nixpkgs.nixlore.dev>
In-Reply-To: <266311.patch.c0e3231a57ef@nixpkgs.nixlore.dev>
References: <266311@nixpkgs.nixlore.dev> <266311.patch.c0e3231a57ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266311#discussion_r1394422264
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -18,12 +18,7 @@ stdenv.mkDerivation {
> [...]
>  
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/aircrack-ng/rtl8188eus/commit/daa3a2e12290050be3af956915939a55aed50d5f.patch";
> -      hash = "sha256-VsvaAhO74LzqUxbmdDT9qwVl6Y9lXfGfrHHK3SbnOVA=";
> -    })
> -  ];
> +  patches = [ ];

```suggestion
```

The `patches` list already defaults to an empty list, so we can drop it.
