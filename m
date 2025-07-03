From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] electron_34-bin: mark as insecure because it's EOL; electron-source.electron_34: remove as it's EOL
Date: Thu, 03 Jul 2025 11:21:19 +0000
Message-ID: <421203.c3031902847@nixpkgs.nixlore.dev>
In-Reply-To: <421203@nixpkgs.nixlore.dev>
References: <421203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421203#issuecomment-3031902847
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my understanding, what does that do to `deltachat-desktop` and `mattermost-desktop`, which are in the list above, but without PRs? Did they not _need_ a fix or will they be broken this way?
> 
> Edit: Added #421888 for mattermost-desktop.

The effect is described in the original PR: https://github.com/NixOS/nixpkgs/pull/419903
It boils down to users having to opt-in to allow an insecure package.
