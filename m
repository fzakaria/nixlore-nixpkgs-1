From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Tue, 10 Jun 2025 15:19:11 +0000
Message-ID: <323382.c2959684097@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#issuecomment-2959684097
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a bit sad this wont work on wayland but it has been a year, let's keep the contributor sane and merge.
> 
> ```
> ➜ kcc
> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: xcb, vnc, vkkhrdisplay, minimalegl, linuxfb, minimal, eglfs, offscreen.
> 
> Aborted (core dumped)
> ```

Indeed, I didn't notice since despite using wayland, kcc runs on my laptop.

```
❯ ./result/bin/kcc
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
QSystemTrayIcon::setVisible: No Icon set
```

It is maybe worth opening an issue. 

And thank you for the merge :)
