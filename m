From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus: unstable-2022-03-19 -> unstable-2023-09-21
Date: Wed, 15 Nov 2023 21:31:51 +0000
Message-ID: <266311.rc1394828789@nixpkgs.nixlore.dev>
In-Reply-To: <266311.rc1394423454@nixpkgs.nixlore.dev>
References: <266311@nixpkgs.nixlore.dev> <266311.rc1394423454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266311#discussion_r1394828789
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -40,6 +35,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/aircrack-ng/rtl8188eus";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ fortuneteller2k ];
> -    broken = (lib.versionAtLeast kernel.version "5.17") || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);
> +    broken = (lib.versionAtLeast kernel.version "6.6") || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);

Sorry, I inverted the logic in my head. Of course, it says everything up to and including 6.5 is fine.
