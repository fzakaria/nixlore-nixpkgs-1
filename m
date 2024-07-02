From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: refactor
Date: Tue, 02 Jul 2024 17:08:12 +0000
Message-ID: <323899.c2203865557@nixpkgs.nixlore.dev>
In-Reply-To: <323899@nixpkgs.nixlore.dev>
References: <323899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323899#issuecomment-2203865557
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be breaking a few things. I have an unfinished build, but at least lix and nix-2.23.1pre20240627_b44909ac fails to build, as well as dnf5 and nanoboyadvance which complains about version constraints and missing functions.
