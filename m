From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 10:46:07 +0000
Message-ID: <400157.rc2052250967@nixpkgs.nixlore.dev>
In-Reply-To: <400157.rc2052232511@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.rc2052232511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052250967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/dleyna.nix b/nixos/modules/services/desktops/dleyna.nix

I just wanted to check that it still works (I last tested it ages ago) but did not even get it to work on nixos-unstable. The whole DLNA/UPNP ecosystem has always been extremely flaky in my experience (slow ARM devices taking tens of seconds for every request, often timing out or otherwise failing because the implementation is broken).

I just gotten VLC on my desktop PC to discover the DLNA server and play the files once but after restarting VLC, I cannot get it to work again.

So I would probably not spend too much time on it. Especially when of the four apps (Totem, GNOME Photos, ~~GNOME Music~~ currently [filtered out](https://gitlab.gnome.org/GNOME/gnome-music/-/merge_requests/713), Rhythmbox), only the last one is somewhat maintained and the package does not even include the necessary `grilo-plugins`.

**Edit:** There is also `pragha` but there, the `grilo-plugins` are disabled by default.
