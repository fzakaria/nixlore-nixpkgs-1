From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/installation-usb: add more flags to dd
Date: Fri, 27 Oct 2023 14:09:52 +0000
Message-ID: <263794.rc1374640341@nixpkgs.nixlore.dev>
In-Reply-To: <263794.patch.3c2efe61dc6a@nixpkgs.nixlore.dev>
References: <263794@nixpkgs.nixlore.dev> <263794.patch.3c2efe61dc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263794#discussion_r1374640341
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -35,7 +35,7 @@ select the image, select the USB flash drive and click "Write".
>  4. Then use the `dd` utility to write the image to the USB flash drive.
> 
>    ```ShellSession
> -  sudo dd if=<path-to-image> of=/dev/sdX bs=4M conv=fsync
> +  sudo dd bs=4M conv=fsync oflag=direct status=progress if=<path-to-image> of=/dev/sdX

Also put the parameters that the user needs to modify to the end, because this is what the user needs to most likely change.
