From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.14.2 -> 3.14.3
Date: Sun, 14 Apr 2024 11:06:02 +0000
Message-ID: <303785.c2054011566@nixpkgs.nixlore.dev>
In-Reply-To: <303785@nixpkgs.nixlore.dev>
References: <303785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303785#issuecomment-2054011566
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `capSysNice = true;` working for you in 3.14.3?
Launching from terminal `gamescope glxgears` for example and it works correctly, but when i'm trying to launch any game on steam with this command line `gamescope -w 2560 -h 1440  -f -r 240 --force-grab-cursor  gamemoderun  --mangoapp %command%`  i got this error: `failed to inherit capabilities: Operation not permittedUploaded AppInterfaceStats to Steam`
Also `--mangoapp` not showing nvidia related sensors. Normal `mangohud` working.
