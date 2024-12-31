From: "h-banii" <h-banii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 3.6.2 -> 3.7.1
Date: Tue, 31 Dec 2024 06:57:58 +0000
Message-ID: <368436.c2566185224@nixpkgs.nixlore.dev>
In-Reply-To: <368436@nixpkgs.nixlore.dev>
References: <368436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368436#issuecomment-2566185224
X-GitHub-Login: h-banii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version 3.7.0 changed the WM_CLASS (app ID on wayland)  to `com.github.th_ch.youtube_music`
PR: https://github.com/th-ch/youtube-music/pull/2758
Issue: https://github.com/th-ch/youtube-music/issues/2687

We should update the `StartupWMClass` in the desktop entry to match that
```diff
- startupWMClass = "YouTube Music"; 
+ startupWMClass = "com.github.th_ch.youtube_music"; 
```
Just like the package in the AUR: https://aur.archlinux.org/packages/youtube-music

<hr>

I don't know if other changes are needed to make it work on Plasma/GNOME, like changing the .desktop and/or icon names. See this: https://github.com/th-ch/youtube-music/issues/2806
