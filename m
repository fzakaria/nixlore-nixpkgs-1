From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Wed, 02 Jul 2025 19:14:49 +0000
Message-ID: <406148.c3029050835@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148#issuecomment-3029050835
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I kind of get it @JohnRTitor and not so long ago I advocated for the same thing https://github.com/NixOS/nixpkgs/pull/403005

But in the end, cursor is the only ozone app that has issues on my end. Full chrome-based browsers work flawlessly on Wayland as far as I can tell, even VScode itself is flawless, but Cursor just stutters periodically, with seconds-long pauses in rendering where it seems unresponsive (but input is buffered and eventually processed).

In my case, is there an easy way to wrap/overlay the cursor package in my NixOS config to unset NIXOS_OZONE_WL? I do want to keep using the Ozone Wayland backend everywhere else, so the all-or-nothing switch isn't good enough.
