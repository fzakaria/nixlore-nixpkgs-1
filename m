From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Sun, 21 Dec 2025 14:30:12 +0000
Message-ID: <373539.c3678842752@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-3678842752
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in NixOS 25.11 (in GNOME).

It seems jellyfin-desktop (the new program name) doesn't log this warning anymore:

```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```

That means the upstream StartupWMClass= value works as is.
