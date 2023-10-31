From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-firmware: use gcc-arm-embedded-11
Date: Tue, 31 Oct 2023 12:58:08 +0000
Message-ID: <263813.rc1377547350@nixpkgs.nixlore.dev>
In-Reply-To: <263813.rc1375445591@nixpkgs.nixlore.dev>
References: <263813@nixpkgs.nixlore.dev> <263813.rc1375445591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263813#discussion_r1377547350
X-GitHub-Login: arachnist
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

@vtuan10 ~~I don't have too much experience with packaging stuff in nixpkgs. Both your method and mine fix this particular issue, but I don't see myself as an authority to say which one is better in any way, or why.~~
nvm, didn't notice you've updated the patch.
