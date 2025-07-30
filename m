From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Wed, 30 Jul 2025 13:13:06 +0000
Message-ID: <412324.c3136303163@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3136303163
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BeatScherrer good catch! thanks for the pointer, that's the real trigger; I can see an issue you opened almost a year ago: https://github.com/89luca89/distrobox/issues/1543.

I do wonder why `distrobox` in NixOS needs to mount '/nix'. In any case I think it should? work regardless, I'd have to dig a bit more to understand why this is breaking this way, but certainly your pointer is accurate @BeatScherrer; thanks!
