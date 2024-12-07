From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 23:00:03 +0000
Message-ID: <352629.c2525335864@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525335864
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even just using a different libc is non-trivial.

Using e.g. musl on Linux is pretty trivial today.

> setting just the libc option in the platform is not enough if your libc is not in the list of predefined options

Sounds like it should be added to the list then?

Anyway, we certainly have the libc information in the platforms, so these checks could definitely use that.
