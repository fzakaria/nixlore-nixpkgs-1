From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wired: init at 0.10.6
Date: Tue, 22 Oct 2024 18:50:03 +0000
Message-ID: <350270.c2430006500@nixpkgs.nixlore.dev>
In-Reply-To: <350270@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270#issuecomment-2430006500
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you differ from the upstream derivation in https://github.com/Toqozz/wired-notify/blob/master/flake.nix and what about the config and systemd files?

I tried to keep the `package.nix` as clean as possible: I relied on that derivation for the dependencies, but for the rest I left the classic compilation and build process (as the developer himself suggests in the README).
`wired` is a software that is launched as a daemon, similar to `dunst`, also for this reason I avoided copying the service; it is usually launched from the wm config.

Do you suggest including them anyway?
