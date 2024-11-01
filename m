From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] execline: add `withDocs` flag, `execline-minimal` variant; lib/systems: use `execline-minimal` for emulator
Date: Fri, 01 Nov 2024 17:25:49 +0000
Message-ID: <352682.c2452279766@nixpkgs.nixlore.dev>
In-Reply-To: <352682@nixpkgs.nixlore.dev>
References: <352682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352682#issuecomment-2452279766
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like they used to be in separate (Nixpkgs) packages but were then merged? I agree it’s a little odd but I figured maintainers wouldn’t want to reverse that decision so I just did the simplest thing to avoid it pulling in a bunch of stuff into closures.
