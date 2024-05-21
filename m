From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Tue, 21 May 2024 14:16:05 +0000
Message-ID: <305127.rc1608415697@nixpkgs.nixlore.dev>
In-Reply-To: <305127.rc1608394414@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev> <305127.rc1608394414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#discussion_r1608415697
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
> @@ -73,6 +74,8 @@ in {
>          ayatana-indicator-datetime
>          ayatana-indicator-messages
>          ayatana-indicator-session
> +      ] ++ lib.optionals (with config; hardware.pulseaudio.enable || services.pipewire.pulse.enable) [

Applied.
