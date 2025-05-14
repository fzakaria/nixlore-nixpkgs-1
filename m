From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 22:00:28 +0000
Message-ID: <405753.c2881685601@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2881685601
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the doc fetching needs to be patched

That error message is referring to a different python version than on my machine. Can you check the directory structure of the result from `nix build .#python3Packages.pysdl3`? There should be `sdl3/__doc__.py` in the relevant site-packages. If the rest of the .py files are in a different place that would explain this error and it would mean I messed up the paths in `postInstall`.
