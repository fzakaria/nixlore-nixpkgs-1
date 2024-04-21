From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayosd: unstable-2023-09-26 -> 0-unstable-2024-04-15
Date: Sun, 21 Apr 2024 06:24:24 +0000
Message-ID: <305672.c2067923327@nixpkgs.nixlore.dev>
In-Reply-To: <305672@nixpkgs.nixlore.dev>
References: <305672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305672#issuecomment-2067923327
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe also patch brightnessctl path? [ErikReider/SwayOSD@`1127176`/src/brightness_backend/brightnessctl.rs#L63](https://github.com/ErikReider/SwayOSD/blob/11271760052c4a4a4057f2d287944d74e8fbdb58/src/brightness_backend/brightnessctl.rs#L63)

The binary should be available globally from the `PATH` environment variable, I would think that in any case you have to place that package as a runtime dependency.
