From: "PastMoments" <PastMoments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Thu, 04 Apr 2024 05:08:35 +0000
Message-ID: <300418.c2036201345@nixpkgs.nixlore.dev>
In-Reply-To: <300418@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#issuecomment-2036201345
X-GitHub-Login: PastMoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After we investigated a bit, seems like it just works if you use `gnome-session` instead of `gnome-remote-desktop` (or `grdctl`). as suggested by the wiki here https://wiki.nixos.org/wiki/Remote_Desktop#GNOME. It may be possible to modify gnome-remote-desktop to be compatible, I'm not very familiar with it myself.


There's also some instability when switching back and forth between enhanced and basic session? As in enhanced session will sometimes not function if you've already logged into a basic session before, even if you log out. Rebooting seems to resolve it quickly.
