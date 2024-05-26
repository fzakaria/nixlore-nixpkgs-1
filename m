From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlp: init at 3.1.2
Date: Sun, 26 May 2024 16:30:35 +0000
Message-ID: <314882.c2132278456@nixpkgs.nixlore.dev>
In-Reply-To: <314882@nixpkgs.nixlore.dev>
References: <314882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314882#issuecomment-2132278456
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the backport label because the old package was broken (https://github.com/NixOS/nixpkgs/issues/296477).

This did not show up in Hydra, since so far `meta.hydraPlatforms = [ ]` was set. I had thought that the package in lib.nix would be built, but I think it wasn't because it appears nowhere in nixpkgs, except as a passthrough of the frontend package.

Also, this breaks no other package.
