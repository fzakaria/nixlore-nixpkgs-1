From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 12 Jan 2025 18:26:52 +0000
Message-ID: <337345.c2585860349@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585860349
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing options in a stable NixOS release in a backwards-incompatible way and modifying the release notes to cover it up is IMHO a big mistake.

It was intended to be merged before the release, I wasn't trying to cover things up. The problem is that several people left comments but never finished their review, essentially stalling the PR.
When I finally updated to 24.11 I discovered that ALSA was compeltely broken by pipewire being enabled by default in some weird enabled-by-default module and I rushed to fix it.

> Yes, sorry, I forgot about adding an mkRemovedOptionModule for it.
> Do you intend to fix this?

I will, but I wouldn't revert both changes now: it will make an even bigger mess.
