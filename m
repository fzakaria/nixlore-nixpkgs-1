From: "tjkirch" <tjkirch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: remove tray icon fix
Date: Fri, 10 May 2024 02:57:22 +0000
Message-ID: <309329.c2103769251@nixpkgs.nixlore.dev>
In-Reply-To: <309329@nixpkgs.nixlore.dev>
References: <309329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309329#issuecomment-2103769251
X-GitHub-Login: tjkirch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused about this change; does it assume that everyone had the "minimize to tray" setting already set?  Or is my installation bugged, in that it doesn't open a window at start?  I've had to right-click the tray icon and click Show, and since there was no tray icon after this update, I had to figure out why nothing appeared and apply `--use-tray-icon` myself.  At least until I could change that setting.

For my use case, I would prefer to have no tray icon but have a window open at program start, but it seems that's not possible at the moment.
