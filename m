From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Wed, 22 May 2024 10:49:52 +0000
Message-ID: <313628.c2124493195@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#issuecomment-2124493195
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `default.nix` becomes part of the `src = ./.`, which causes the package rebuild.

I don't think this is a relevant blocker.
