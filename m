From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncspot: Adjust defaults to upstream
Date: Thu, 18 Apr 2024 23:38:05 +0000
Message-ID: <305038.rc1571514090@nixpkgs.nixlore.dev>
In-Reply-To: <305038.patch.93c36c006ac8@nixpkgs.nixlore.dev>
References: <305038@nixpkgs.nixlore.dev> <305038.patch.93c36c006ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305038#discussion_r1571514090
X-GitHub-Login: marsam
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

Would you mind changing this to `withCrossterm`?
Besides that, LGTM. Thanks!
