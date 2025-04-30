From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 21:35:59 +0000
Message-ID: <403005.c2843338505@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2843338505
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec When I first booted up cursor (but this was before your most recent update, so on 0.48.9), I would get a corrupt window full of graphical artifacts and unusable. When I built the package from my nixpkgs it worked just fine.

I just tried the old version again but I can't reproduce it anymore, but basically the wayland version worked for me when x11 was glitching out.

I'm on Nixos 6.14 and Nvidia 570.133. It seems to be working regardless of the platform hint now, though I would prefer to use a wayland window on my wayland session. I can always tweak my launch params further if it's causing problems for other people.
