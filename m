From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-{bin,source}: fix icon in KDE Task switcher
Date: Sat, 19 Apr 2025 10:17:09 +0000
Message-ID: <399903.c2816646277@nixpkgs.nixlore.dev>
In-Reply-To: <399903@nixpkgs.nixlore.dev>
References: <399903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399903#issuecomment-2816646277
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Different from upstream? Could you explain a bit what you mean because I don't see that change in this PR.
> 
> The official `.deb` file which is unpacked in the `signal-desktop-bin` contains the file `signal-desktop.desktop`, this PR installs it as `signal.desktop`.

OK fair enough, it's just a file rename... I don't have a strong opinion on this, one or the other, it's fine for me.

Perhaps Sandro will explain why he decided to do that?
