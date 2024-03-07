From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Thu, 07 Mar 2024 07:09:59 +0000
Message-ID: <261320.c1982670154@nixpkgs.nixlore.dev>
In-Reply-To: <261320@nixpkgs.nixlore.dev>
References: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320#issuecomment-1982670154
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@genevieve-me You can use Pipewire by:
1. disabling pulseaudio
2. enabling pipewire and then pipewire-pulseaudio, so that GNOME does not complain anymore about missing pulseaudio

I don't use NixOS anymore, so I may be in the wrong here somewhere. It looks like [GNOME still uses pulseaudio](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome.nix#L323).
