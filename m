From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Thu, 09 Jan 2025 16:00:12 +0000
Message-ID: <337345.c2580645426@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2580645426
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that this option is no longer available, do you have any ideas on how I can adjust my configuration?

If you only use pipewire and don't really have to save any other state, I would just run that command during the boot.
Alternatively you could try `hardware.alsa.enable = true;` and `services.pipewire.enable = lib.mkForce true`.

I could bring back the option to only enable alsa-store, but honestly this seems a very strange edge case.
