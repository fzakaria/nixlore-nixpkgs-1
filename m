From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Tue, 02 Jan 2024 10:57:56 +0000
Message-ID: <277565.c1873879611@nixpkgs.nixlore.dev>
In-Reply-To: <277565@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#issuecomment-1873879611
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now Wayland support is mandatory?

I copied upstream:

https://github.com/NixOS/nixpkgs/blob/29972cdbc2ad70c7db8a1abf523c771aa8465f82/pkgs/applications/emulators/duckstation/default.nix#L107-L113

Same thing of PCSX2:

https://github.com/NixOS/nixpkgs/blob/b0d36bd0a420ecee3bc916c91886caca87c894e9/pkgs/applications/emulators/pcsx2/default.nix#L114-L120

I removed `enableWayland` because having both would be a mess.
