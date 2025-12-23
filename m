From: "ryanc-me" <ryanc-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Tue, 23 Dec 2025 21:11:22 +0000
Message-ID: <279434.c3687976186@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-3687976186
X-GitHub-Login: ryanc-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting the same thing:
```
Dec 24 10:06:06 idir firefox.desktop[674724]: Error: no DISPLAY environment variable specified
```

And can confirm `systemctl --user restart xdg-desktop-portal.service` temporarily fixes it.
