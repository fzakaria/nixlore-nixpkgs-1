From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] jellyfin: fix makeWrapperArgs after #313005
Date: Wed, 19 Jun 2024 12:44:16 +0000
Message-ID: <321013.r2128183532@nixpkgs.nixlore.dev>
In-Reply-To: <321013@nixpkgs.nixlore.dev>
References: <321013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321013#pullrequestreview-2128183532
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test pass, and I can see the `webdir` argument:
```
jellyfin[852]: [12:42:29] [INF] [4] Main: Arguments: ["/nix/store/zcj90caf6cyn30jca3gczfzz3jjhlyk0-jellyfin-10.9.6/lib/jellyfin/jellyfin.dll", "--ffmpeg=/nix/store/sahkv39jnsgwr7drg3ih7rlyhds7js35-jellyfin-ffmpeg-6.0.1-6-bin/bin/ffmpeg", "--webdir=/nix/store/r6g9zc1nqvmmdyi9jw3c5vq6fvr0x7z1-jellyfin-web-10.9.6/share/jellyfin-web", "--datadir", "/var/lib/jellyfin", "--configdir", "/var/lib/jellyfin/config", "--cachedir", "/var/cache/jellyfin", "--logdir", "/var/lib/jellyfin/log"]
```
---

Result of `nixpkgs-review pr 321013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jellyfin

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
