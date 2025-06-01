From: "contre95" <contre95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Velocidrone
Date: Sun, 01 Jun 2025 14:29:05 +0000
Message-ID: <324683.c2927310963@nixpkgs.nixlore.dev>
In-Reply-To: <324683@nixpkgs.nixlore.dev>
References: <324683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324683#issuecomment-2927310963
X-GitHub-Login: contre95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda manage to make it work on NixOs using `steam-run` and the Debian Launcher they provider on their website.
 
```
UNITY_DISABLE_PLUGINS=1 SDL_VIDEO_FULLSCREEN_HEAD=0 SDL_VIDEO_FULLSCREEN_DISPLAY=0  SDL_VIDEODRIVER=x11  QT_QPA_PLATFORM=xcb steam-run ./Launcher  -screen-width 1280 -screen-height 720
```

FTR, I contacted the Velocidrone team and they responded quite reasonably:

> This is so niche that there would be zero business reason for us to engage in doing specific work on this as in the 8 years we have been providing the simulator we have never until today been asked to do anything with this distribution of Linux.
