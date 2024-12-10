From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Tue, 10 Dec 2024 13:52:03 +0000
Message-ID: <362118.c2531699092@nixpkgs.nixlore.dev>
In-Reply-To: <362118@nixpkgs.nixlore.dev>
References: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118#issuecomment-2531699092
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dconf key is still the same after relog.

localectl:
```
System Locale: LANG=C.UTF-8
    VC Keymap: (unset)
   X11 Layout: us
    X11 Model: pc104
  X11 Variant: intl
  X11 Options: terminate:ctrl_alt_bksp,caps:backspace
```

But it is also worth mentioning that I use IBus & that may or may not be the cause of the bug. Mind you, I'm not _using_ it to type English. It's just there for languages that need it. Friendly reminder that GNOME hooks directly to IBus itself, which is not the way it works on other desktops, in case that makes a difference.
