From: "Octelly" <Octelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Tue, 14 Jan 2025 13:06:50 +0000
Message-ID: <359680.c2589866784@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2589866784
X-GitHub-Login: Octelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you ensured that ALVR is not blocked? I think the file `~/.steam/steam/config/steamvr.vrsettings` lists blocked plugins etc.

SteamVR would crash for me with all AMD hw as well and would block the ALVR plugin on restart, but I did unblock it every single time. The furtherest I got was black inside the Quest, but for that it needs to connect first, so ALVR does run to at least some extent. (it would show the pre-connect environment in the headset instead, not black)

> https://discourse.nixos.org/t/vr-not-working-correctly-drm-leasing-issue/58684/9

The DRM issue mentioned here seems like it could be the root cause.

Regardless, it did not work for me on Plasma 6 Wayland or Xorg on NixOS. I did get it working on Arch, albeit with streaming artifacts. (both Linux Zen)

(AMD Ryzen 7 5700, AMD Radeon RX 5500 XT, 32 GB RAM, PC wired, headset on 5Ghz WiFi)
