From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing gtk3 gsettings-schemas
Date: Sun, 06 Jul 2025 00:18:02 +0000
Message-ID: <422809.c3040474499@nixpkgs.nixlore.dev>
In-Reply-To: <422809@nixpkgs.nixlore.dev>
References: <422809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422809#issuecomment-3040474499
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/405950 should be reverted I guess?

I ran into this on a very minimal VM, that has no desktop environment and no gtk installed (Wayland socket passed to the host via virtio-gpu).

How does a QT app detect a environment where it would use the gtk file dialog?
