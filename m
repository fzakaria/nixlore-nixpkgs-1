From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.filterOptions
Date: Sat, 16 Mar 2024 05:56:47 +0000
Message-ID: <295337.c2001789440@nixpkgs.nixlore.dev>
In-Reply-To: <295337@nixpkgs.nixlore.dev>
References: <295337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295337#issuecomment-2001789440
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case is filtering options prior to generating documentation for them.
The actual usage is [here](https://github.com/molybdenumsoftware/pr-tracker/blob/356ee198748befcfc83a4fe04e1564979db5b6f1/packages/nixos-modules-manual/package.nix#L39-L42). Docs [here](https://molybdenumsoftware.github.io/pr-tracker/nixos-modules/).

Without that filtering, documentation for all of Nixpkgs' NixOS options would be generated.
