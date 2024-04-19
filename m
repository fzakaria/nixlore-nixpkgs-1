From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncspot: Adjust defaults to upstream
Date: Fri, 19 Apr 2024 09:14:09 +0000
Message-ID: <305038.rc1572079372@nixpkgs.nixlore.dev>
In-Reply-To: <305038.rc1571514090@nixpkgs.nixlore.dev>
References: <305038@nixpkgs.nixlore.dev> <305038.rc1571514090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305038#discussion_r1572079372
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
> @@ -6,12 +6,13 @@
> [...]
> +, withALSA ? false, alsa-lib
>  , withClipboard ? true, libxcb, python3
>  , withCover ? false, ueberzug
> -, withPulseAudio ? false, libpulseaudio
> +, withPulseAudio ? true, libpulseaudio
>  , withPortAudio ? false, portaudio
>  , withMPRIS ? true, withNotify ? true, dbus
> +, withCross ? true

Sure, thanks for the review :)
