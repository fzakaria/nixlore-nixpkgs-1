From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sun, 01 Jun 2025 15:25:26 +0000
Message-ID: <412648.rc2119251571@nixpkgs.nixlore.dev>
In-Reply-To: <412648.patch.dad944248a7e@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev> <412648.patch.dad944248a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#discussion_r2119251571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -111,6 +111,10 @@ in
>            Enabling this and using version 545 or newer of the proprietary NVIDIA
>            driver causes it to provide its own framebuffer device, which can cause
>            Wayland compositors to work when they otherwise wouldn't.
> +
> +          This setting should not be confused with the
> +          Intel "modesetting" Xorg driver (`"modesetting"` in

Note that modesetting is not specific to Intel, it's a generic driver included in xorg-server.
