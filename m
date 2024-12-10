From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Tue, 10 Dec 2024 10:44:51 +0000
Message-ID: <337345.c2531199289@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2531199289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now `hardware.alsa.enable` disables pulse and pipewire to avoid this sort of issues.

Anyway, given the complete lack of consideration given to ALSA during the 24.11 release cycle by other maintainers, I think having this module is critical.
