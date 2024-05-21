From: "lVentus" <lVentus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNote crash
Date: Tue, 21 May 2024 13:47:23 +0000
Message-ID: <313375.c2122680201@nixpkgs.nixlore.dev>
In-Reply-To: <313375@nixpkgs.nixlore.dev>
References: <313375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313375#issuecomment-2122680201
X-GitHub-Login: lVentus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce your issue. I've tried running `nix run nixpkgs/33d1e75#rnote` (with and without `GSK_RENDERER=gl` variable you mentioned in https://github.com/flxzt/rnote/issues/1103), drew a few strokes, selected them and moved around, made a new tab and repeated these actions. No crash.
> 
> 
> 
> Can you try temporarily removing your custom gtk.css and trying to repro this issue? It should be in `~/.config/gtk-4.0/gtk.css`. Maybe a custom theme is making rnote crash.

I just found gtk part is not a problem. I got my pen out of charge, so I tested with mouse. It didn't crash. I can do everything. but with a pen, it may crash, when I just click some menu buttons. So it should be a stylus problem?
