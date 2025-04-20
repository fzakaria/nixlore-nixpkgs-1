From: "h-banii" <h-banii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: fix MPRIS's DesktopEntry property
Date: Sun, 20 Apr 2025 07:21:37 +0000
Message-ID: <400277.c2817038581@nixpkgs.nixlore.dev>
In-Reply-To: <400277@nixpkgs.nixlore.dev>
References: <400277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400277#issuecomment-2817038581
X-GitHub-Login: h-banii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an issue opened upstream for this?

No, because it's not an issue there, only here.

Upstream names the desktop entry file as `youtube-music.desktop` and MPRIS's DesktopEntry is set to `youtube-music` accordingly, which works perfectly fine.

The problem here is that https://github.com/NixOS/nixpkgs/pull/399799 updated the desktop entry name to `com.github.th_ch.youtube_music.desktop`, which does not match MPRIS's DesktopEntry, so it breaks MPRIS clients like Gnome.

However, there's a discussion on upstream about possibly changing the desktop entry name here:
https://github.com/th-ch/youtube-music/issues/2806
