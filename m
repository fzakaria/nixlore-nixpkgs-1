From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Fri, 26 Apr 2024 22:23:02 +0000
Message-ID: <305013.c2080189345@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2080189345
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like some kind of warning, bcz a recommended package is missing. If you create a shell with codetools included, it should go away, no?

indeed the warning goes away with `rPackages.codetools` in `nix-shell` `buildInputs`. But its super weird. Sounds a bit similar as this one: https://www.mail-archive.com/debian-bugs-rc@lists.debian.org/msg606635.html However, terra does now not depend on raster anymore. So if then would it be somehow related to the order of installation? Or we just put codetools into the runtime to fix the weird warnings on macOS?
