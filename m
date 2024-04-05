From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] box2d: multiple changes
Date: Fri, 05 Apr 2024 13:01:20 +0000
Message-ID: <301474.c2039750441@nixpkgs.nixlore.dev>
In-Reply-To: <301474@nixpkgs.nixlore.dev>
References: <301474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301474#issuecomment-2039750441
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Carbon comes from Darwin frameworks? E.g. see how `scummvm` line works in `all-packages.nix`

As a LibreOffice maintainer (who doesn't have a nice setup to build it, though), I have zero objections to conditioning-out stuff broken on Darwin when a vendored version is used anyway. Yeah, it's better not to do this if there is a cheap fix, but if not, so be it.
