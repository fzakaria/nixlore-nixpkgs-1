From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam's desktop session doesn't invoke systemd unit graphical-session.target
Date: Tue, 24 Jun 2025 02:47:13 +0000
Message-ID: <419121.c2998588373@nixpkgs.nixlore.dev>
In-Reply-To: <419121@nixpkgs.nixlore.dev>
References: <419121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419121#issuecomment-2998588373
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but those don't come with clear licensing terms.

Hope that can improve eventually, perhaps if SteamOS ever gets a general platform release.

> It's not just this issue, it's also that the entire session setup is weird and wrong.

Indeed, their seems to be a lot of moving parts and config around this. Even after migrating to Jovian-NixOS, I still couldn't get a glitch free HDMI signal out, nor matched gamescope FPS performance to a regular working nested session using KDE Plasma. But then again, I'm not running SteamDeck hardware, and never expected perfect Nvidia support on Linux in general.
