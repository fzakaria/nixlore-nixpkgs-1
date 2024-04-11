From: "septem9er" <septem9er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Thu, 11 Apr 2024 07:34:45 +0000
Message-ID: <303074.c2049105307@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2049105307
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that disabling MFX is an issue.

Is this change compared to upstream documented somewhere? I couldn't find anything. Could we improve the documentation, so that people know about this change and how to enable libvpl support in ffmpeg without having to look through the nixpkg?

Personally I was configuring hardware acceleration for jellyfin, the wiki of which specifically says that libva is enabled in ffmpeg > 6.0.

That this isn't the case in Nixpkg, not even with ffmpeg-jellyfin, isn't mentioned in the [Jellyfin](https://wiki.nixos.org/wiki/Jellyfin), [Accelerated Video Playback](https://wiki.nixos.org/wiki/Accelerated_Video_Playback) or the [Intel Graphics](https://wiki.nixos.org/wiki/Intel_Graphics) NixOS Wiki Pages.
