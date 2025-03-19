From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 1.4.0 -> 1.4.1
Date: Wed, 19 Mar 2025 22:21:19 +0000
Message-ID: <389824.c2738305718@nixpkgs.nixlore.dev>
In-Reply-To: <389824@nixpkgs.nixlore.dev>
References: <389824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389824#issuecomment-2738305718
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes a segfault within mpv/libaudioconvert, when playing back certain (in my case mp4) files. As such, it would be great, if it could be merged into master soon-ish.

https://github.com/mpv-player/mpv/issues/16050
https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/4595
