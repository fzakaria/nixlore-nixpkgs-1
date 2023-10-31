From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-firmware: use gcc-arm-embedded-11
Date: Tue, 31 Oct 2023 13:00:42 +0000
Message-ID: <263813.rc1377550573@nixpkgs.nixlore.dev>
In-Reply-To: <263813.rc1375445591@nixpkgs.nixlore.dev>
References: <263813@nixpkgs.nixlore.dev> <263813.rc1375445591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263813#discussion_r1377550573
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
> @@ -7,7 +7,7 @@
>  , libusb1
>  , wxGTK32
>  , python3
> -, gcc-arm-embedded
> +, gcc-arm-embedded-11

Your way is better IMO as this is a current workaround until klipper fixes this issue, no need to change the `klipper-firmware` derivation 👍
