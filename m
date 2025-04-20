From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: fix MPRIS's DesktopEntry property
Date: Sun, 20 Apr 2025 08:04:03 +0000
Message-ID: <400277.c2817052341@nixpkgs.nixlore.dev>
In-Reply-To: <400277@nixpkgs.nixlore.dev>
References: <400277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400277#issuecomment-2817052341
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there an issue opened upstream for this?
> 
> No, because it's not an issue there, only here.

Fair enough!
 
> Upstream names the desktop entry file as `youtube-music.desktop` and MPRIS's DesktopEntry is set to `youtube-music` accordingly, which works perfectly fine.
> 
> The problem here is that #399799 updated the desktop entry name to `com.github.th_ch.youtube_music.desktop`, which does not match MPRIS's DesktopEntry, so it breaks MPRIS clients like Gnome.
> 
> However, there's a discussion on upstream about possibly changing the desktop entry name here: [th-ch/youtube-music#2806](https://github.com/th-ch/youtube-music/issues/2806)

Thanks for the explanation. If by any chance that discussion lead to a fix, our custom patch can be removed?
If that's true, then I would update the comment in the nix file mentioning the upstream issue.
