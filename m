From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-goal-launcher: init at 2.4.0
Date: Sat, 24 Feb 2024 10:54:20 +0000
Message-ID: <265090.c1962327155@nixpkgs.nixlore.dev>
In-Reply-To: <265090@nixpkgs.nixlore.dev>
References: <265090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265090#issuecomment-1962327155
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also gave a try to 2.4.1, and it has even more problems.
For some reason, when selecting Jak 3, the terminal is spammed with error that conclude with:
```
undefined symbol: wl_proxy_marshal_flags
```

And at the end:
```
GStreamer element appsink not found. Please install it
GStreamer element autoaudiosink not found. Please install it
```

I don't know what to do about that. Closing, since there's little point to having a derivation here compared to just using the AppImage normally.
