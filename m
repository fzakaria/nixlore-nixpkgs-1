From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wired: init at 0.10.6
Date: Tue, 22 Oct 2024 22:19:47 +0000
Message-ID: <350270.r2386448578@nixpkgs.nixlore.dev>
In-Reply-To: <350270@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270#pullrequestreview-2386448578
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I tried to keep the package.nix as clean as possible: I relied on that derivation for the dependencies, but for the rest I left the classic compilation and build process (as the developer himself suggests in the README).
wired is a software that is launched as a daemon, similar to dunst, also for this reason I avoided copying the service; it is usually launched from the wm config.

The developer includes the service in the repo and installs it and the config files here:
https://github.com/Toqozz/wired-notify/blob/043af1d042ebb9a553c7f84a647b75f93175dd4f/flake.nix#L49-L55

> Do you suggest including them anyway?

You don't have to for my approval.
But I think someone using upstreams flake overlay or package directly should be least surprised switching to our nixpkgs version.
