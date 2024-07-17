From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Second monitor doesn't work
Date: Wed, 17 Jul 2024 08:03:55 +0000
Message-ID: <303153.c2232685972@nixpkgs.nixlore.dev>
In-Reply-To: <303153@nixpkgs.nixlore.dev>
References: <303153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303153#issuecomment-2232685972
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`WLR_DRM_DEVICES` can cause issues, but since it seems to be commented out, it won't.
As for anything else, I don't see anything obviously wrong. Note that the xserver/libinput configs don't apply to Hyprland.

Can you also paste your `hyprland.conf` in a https://gist.github.com?
