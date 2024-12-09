From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Mon, 09 Dec 2024 20:47:03 +0000
Message-ID: <337345.c2529412963@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2529412963
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recently upgraded to 24.11 and followed the instructions to add to actkbd what sound.mediaKeys did. However, that doesn't seem to work: amixer says Mixer attach default error: Host is down.

The module should work exactly as before, plus a couple of extra options.

> I guess this is because actkbd runs as root and PipeWire runs as a user service, which makes sense.

If you're using pipewire you probably shouldn't need this module at all. If you're just trying to control the volume use actkbd to map whatever commands pipewire uses to control the volume to a key.
