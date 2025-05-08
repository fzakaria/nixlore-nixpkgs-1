From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 19:18:25 +0000
Message-ID: <405320.c2864045455@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2864045455
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the `no platform plugin` error when running unwrapped:

```
/nix/store/4q45swm65wfprm841ijjg9hcs2kjj68y-telegram-desktop-5.13.1/bin/.telegram-desktop-wrapped
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
Qt: Session management error: Could not open network socket
QPainter::begin: Paint device returned engine == 0, type: 2
QWidget::render: Cannot render with an inactive painter
kf.windowsystem: Could not find any platform plugin
qt.gui.imageio.jpeg: Corrupt JPEG data: premature end of data segment
```

...but no crash.
