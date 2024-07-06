From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Sat, 06 Jul 2024 15:05:57 +0000
Message-ID: <319809.c2211792442@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2211792442
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this after not having the issue for a couple months. Don't really know what changed. But I didn't add sound.enable myself, I don't think. I'm pretty certain the installer generated it along with the pipewire config. Is this something that needs to be looked at as well?
