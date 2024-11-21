From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Thu, 21 Nov 2024 23:38:50 +0000
Message-ID: <349714.c2492571827@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#issuecomment-2492571827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to launch the application successfully on wayland:
```
❯ /nix/store/vd1d202vlfxhagxsx4hh6pfwlmafzd5i-nagstamon-3.16.2/bin/nagstamon.py 
[Errno 2] No such file or directory: '/home/gaetan/.nagstamon/nagstamon.pid'
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, xcb, minimal, offscreen, minimalegl, vkkhrdisplay, vnc, eglfs.

fish: Job 1, '/nix/store/vd1d202vlfxhagxsx4hh…' terminated by signal SIGABRT (Abort)
```
