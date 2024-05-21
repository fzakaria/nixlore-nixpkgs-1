From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNote crash
Date: Tue, 21 May 2024 12:06:31 +0000
Message-ID: <313375.c2122486214@nixpkgs.nixlore.dev>
In-Reply-To: <313375@nixpkgs.nixlore.dev>
References: <313375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313375#issuecomment-2122486214
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce your issue. I've tried running `nix run nixpkgs/33d1e75#rnote` (with and without `GSK_RENDERER=gl` variable you mentioned in https://github.com/flxzt/rnote/issues/1103), drew a few strokes, selected them and moved around, made a new tab and repeated these actions. No crash.

Can you try temporarily removing your custom gtk.css and trying to repro this issue? It should be in `~/.config/gtk-4.0/gtk.css`. Maybe a custom theme is making rnote crash.
