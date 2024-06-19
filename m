From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] jellyfin/jellyfin-web: 10.9.3 -> 10.9.6
Date: Wed, 19 Jun 2024 12:30:19 +0000
Message-ID: <318923.c2178585613@nixpkgs.nixlore.dev>
In-Reply-To: <318923@nixpkgs.nixlore.dev>
References: <318923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318923#issuecomment-2178585613
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit I can't reproduce this behavior when running the Jellyfin test on `nixos-24.05`. Is this still an issue? Are you on the latest commit of `nixos-24.05`?

Here's what I have running the test:

```
jellyfin[860]: [12:25:42] [INF] [4] Main: Environment Variables: ["[DOTNET_ROOT, /nix/store/yf7bwijs5vw17gnnr6k7ys3zjixm1rzb-aspnetcore-runtime-8.0.5]", "[JELLYFIN_LOG_DIR, /var/lib/jellyfin/log]"]
jellyfin[860]: [12:25:42] [INF] [4] Main: Arguments: ["/nix/store/d2jhkz0ah5agb3h5y54dznd1b0ksxdm3-jellyfin-10.9.6/lib/jellyfin/jellyfin.dll", "--ffmpeg", "/nix/store/sahkv39jnsgwr7drg3ih7rlyhds7js35-jellyfin-ffmpeg-6.0.1-6-bin/bin/ffmpeg", "--webdir", "/nix/store/r6g9zc1nqvmmdyi9jw3c5vq6fvr0x7z1-jellyfin-web-10.9.6/share/jellyfin-web", "--datadir", "/var/lib/jellyfin", "--configdir", "/var/lib/jellyfin/config", "--cachedir", "/var/cache/jellyfin", "--logdir", "/var/lib/jellyfin/log"]
```
