From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.18.2 -> 5.19.0
Date: Sun, 27 Apr 2025 23:29:18 +0000
Message-ID: <401305.c2833693084@nixpkgs.nixlore.dev>
In-Reply-To: <401305@nixpkgs.nixlore.dev>
References: <401305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401305#issuecomment-2833693084
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what the... there's no reference to `makeBinaryWrapper` it's a explicit `makeShellWrapper` but `/bin/tidal-hifi` is a binary wrapper

Edit: changing `makeWrapper` to `makeShellWrapper` in the `postFixup` fixed it, it must be `wrapGAppsHook3`
