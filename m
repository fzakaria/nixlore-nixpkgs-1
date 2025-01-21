From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Tue, 21 Jan 2025 19:27:40 +0000
Message-ID: <337345.c2605565624@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2605565624
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think alsa should be on by default, it never was (`sound.enable` defaulted to false).
However graphical-session.nix does need rethinking: just enabling the xserver shouldn't start a speech synthesizer, a sound server, install icons andi desktop menus, etc. This is all stuff that should be pulled in by a desktop environment.
