From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Sat, 30 Dec 2023 16:22:17 +0000
Message-ID: <277367.c1872558795@nixpkgs.nixlore.dev>
In-Reply-To: <277367@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#issuecomment-1872558795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit unsure whether libsignal-ffi should be its own package or be part of the mautrix-signal package

At the end of the day it's our job to provide a package set that works _together_, not a bunch of packages at the latest version (of course, that's not a hard rule, but something we should be keeping in mind generally).

My suggestion would be to still leave a warning in the `libsignal-ffi` nix expression, but as amintainer you should be pinged anyways on updates.

While you're at it, feel free to also add me to the list of maintainers for mautrix-signal (thought I already was :thinking: ) :)
