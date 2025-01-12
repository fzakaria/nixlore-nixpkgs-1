From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 12 Jan 2025 16:09:42 +0000
Message-ID: <337345.c2585793133@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585793133
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing options in a stable NixOS release in a backwards-incompatible way and modifying the release notes to cover it up is IMHO a big mistake. People that have already migrated to 24.11 cannot be expected to diff the release notes when their config breaks on stable.

This change shouldn't have been self-merged to master and self-backported to 24.11 in its current shape. I would suggest to revert.

> Yes, sorry, I forgot about adding an mkRemovedOptionModule for it.

Do you intend to fix this?
