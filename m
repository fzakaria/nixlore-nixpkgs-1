From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Fri, 22 Mar 2024 23:44:42 +0000
Message-ID: <296950.c2016155733@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2016155733
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the derivation, the desktop file is buggy - it uses hardcoded values as `/usr/bin/vlc`.

Yes, I've already made a PR for upstream fixing it and it has been merged. But it will only be there in the next version. Unless we write our own patches or decide to package something that is not a release according to upstream.

Edit: However it also has `TryExec` at least, so it simply does not show up. I think not having a desktop file is acceptable?

This package also does not have a desktop icon on Fedora. If we decided to add a patch for it, then I would like an option to disable creating a desktop file for it. It is simply a plugin after all, and I have set up my VLC to automatically have it as a plugin regardless.
