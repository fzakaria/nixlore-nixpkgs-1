From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 15:10:15 +0000
Message-ID: <326262.c2228735317@nixpkgs.nixlore.dev>
In-Reply-To: <326262@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#issuecomment-2228735317
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use ALSA without a sound demon and have the basic functionality of Pulseaudio/Pipewire/etc (per-application volume controls, software mixing, bluetooth audio...). Removing this module is really a pity because ALSA is basically the only sound system that can be extensively configured in a declarative way.
