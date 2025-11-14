From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: Allow enabling text-input-v3 for electron apps using wayland
Date: Fri, 14 Nov 2025 02:18:31 +0000
Message-ID: <394395.c3530528905@nixpkgs.nixlore.dev>
In-Reply-To: <394395@nixpkgs.nixlore.dev>
References: <394395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394395#issuecomment-3530528905
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I will close this since both electron and chromium default to wayland now based on XDG_SESSION_TYPE ([Chromium link](https://issues.chromium.org/issues/40083534#comment599)). From my usage on niri (which only supports text-input-v3) in nixos-unstable, electron and chromium apps on wayland work fine with fcitx5.
