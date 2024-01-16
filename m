From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Tue, 16 Jan 2024 11:02:41 +0000
Message-ID: <279936.c1893520678@nixpkgs.nixlore.dev>
In-Reply-To: <279936@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#issuecomment-1893520678
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279936` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist

  6 packages built:

- flet-client-flutter
- flet-client-flutter.pubcache
- python311Packages.flet-core
- python311Packages.flet-core.dist
- python312Packages.flet-core
- python312Packages.flet-core.dist
