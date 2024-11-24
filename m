From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Fix build on darwin
Date: Sun, 24 Nov 2024 03:39:33 +0000
Message-ID: <358601.c2495782240@nixpkgs.nixlore.dev>
In-Reply-To: <358601@nixpkgs.nixlore.dev>
References: <358601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495782240
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that on Linux we devendor `harfbuzz-ng`, right? It would be really nice if we could do the same for Darwin.

While grepping the logs, I find `use_system_harfbuzz=true` args is added to the `gn` command in the linux build logs, but not in the darwin build.

I believe `use_system_harfbuzz=true` will be automatically set on linux, but not on darwin.
