From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Fri, 14 Jun 2024 13:56:57 +0000
Message-ID: <319809.c2168110223@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2168110223
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r did you remove `sound.enable`? that is not meant to be used with pipewire, pw has its own alsa-compat
