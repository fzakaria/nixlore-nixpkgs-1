From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones-toolbox: 0.0.4 -> 0.0.5
Date: Thu, 16 May 2024 17:28:10 +0000
Message-ID: <261845.c2115822890@nixpkgs.nixlore.dev>
In-Reply-To: <261845@nixpkgs.nixlore.dev>
References: <261845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261845#issuecomment-2115822890
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nyabinary does it work for you? even after adding udev rules it still doesn't show amp config.
> > i've checked and it works fine under ubuntu and macos
> 
> Last time I tried it, it did work for me, maybe ask around in the ploopy discord/

Already did

Does it have GStreamer errors in your output?
e.g
```
GStreamer element autoaudiosink not found. Please install it
```

upd: eh, nope, unrelated in the end. I've fixed the warnings in terminal with `nix-shell -p gst_all_1.gstreamer gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly gst_all_1.gst-plugins-base`, but it still doesn't show configuration
