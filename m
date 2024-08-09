From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 20:20:47 +0000
Message-ID: <332229.c2278685339@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278685339
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely not a security fix but rather can be considered a package addition, which is a valid reason for backport. The diff is indeed large, but the `linux` section is more or less the same (ignoring the indentation changes).

If we choose to not backport this, it will be harder to backport version upgrades in future. The changes for the `linux` section is very insignificant.
