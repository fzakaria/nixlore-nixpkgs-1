From: "acesyde" <acesyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Sat, 09 Mar 2024 20:49:16 +0000
Message-ID: <289799.c1986976518@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1986976518
X-GitHub-Login: acesyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, this is not required. It seems the package doesn't properly work without additional changes even on macOS, so I doubt it would "just work" on Windows as well.

Oh thanks for that, hope I can use nix pkgs on Windows someday

> (AppleSystemPolicy) ASP: Security policy would not allow process

Seems to be related to macos only with the [gatekeeper](https://developer.apple.com/forums/thread/706442), maybe you should allow the process before using it
