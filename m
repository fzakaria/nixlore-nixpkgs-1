From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Sat, 12 Jul 2025 17:12:53 +0000
Message-ID: <397333.c3065881828@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3065881828
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpv-player/mpv/pull/16527 should fix this upstream. It will install the encoding-profiles.conf to the system data directory rather than `/etc`. We will still want to set `sysconfdir` to `/etc` rather than `{prefix}/etc` but that is easy to do as part of the build.
