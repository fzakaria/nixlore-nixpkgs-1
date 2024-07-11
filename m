From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Thu, 11 Jul 2024 10:33:37 +0000
Message-ID: <324822.rc1673793811@nixpkgs.nixlore.dev>
In-Reply-To: <324822.rc1672184214@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.rc1672184214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1673793811
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +, pulseSupport ? true, libpulseaudio
> +
> +, gsettings-desktop-schemas
> +
> +# For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
> +, libvaSupport ? true, libva
> +
> +# For Vulkan support (--enable-features=Vulkan)

This is also a hangover of basing the revised Wavebox package on the Google Chrome package in Nixpkgs.
