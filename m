From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Sun, 27 Apr 2025 12:45:16 +0000
Message-ID: <401680.rc2062619265@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2059941930@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2059941930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2062619265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix

> There's nothing pkgs specific here. Should we move this into lib.cli ?

There's also nothing lib specific here.

> It's small enough,

Smallness is not a criterium for `lib` additions.

> and I doubt it'll change.

Famous last words.


------

So we're at an apparent impasse.
I might know a place...
