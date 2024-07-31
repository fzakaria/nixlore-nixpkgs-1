From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: system-wide config is in Nix store
Date: Wed, 31 Jul 2024 02:25:50 +0000
Message-ID: <329258.c2259517647@nixpkgs.nixlore.dev>
In-Reply-To: <329258@nixpkgs.nixlore.dev>
References: <329258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329258#issuecomment-2259517647
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the source code of mpv:

https://github.com/mpv-player/mpv/blob/06470899dfd73069ee439ebe71b5c132de8fe54d/etc/mpv.conf#L10-L14

```sh
# Configuration files are read system-wide from /usr/local/etc/mpv.conf
# and per-user from ~/.config/mpv/mpv.conf, where per-user settings override
# system-wide settings, all of which are overridden by the command line.
```

I suspect it will not be possible from our side.
