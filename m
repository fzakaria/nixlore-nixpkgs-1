From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmsynth
Date: Fri, 24 Jan 2025 18:32:10 +0000
Message-ID: <373829.c2613150483@nixpkgs.nixlore.dev>
In-Reply-To: <373829@nixpkgs.nixlore.dev>
References: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829#issuecomment-2613150483
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems related https://github.com/lvtk/lvtk/issues/14 it seems `ttl2c` is just a separate project https://github.com/lvtk/ttl2c/ which is not packaged in nixpkgs.

The current state of `lvtk` package in nixpkgs is misleading. In `pkgs/by-name/lv/lvtk/package.nix` it sets `meta.mainProgram = "ttl2c"` but it’s not part of the package anymore. There seems to be no own package for `ttl2c` in nixpkgs.
