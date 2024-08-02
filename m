From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recoll: build is failing
Date: Fri, 02 Aug 2024 17:37:26 +0000
Message-ID: <331807.c2265854002@nixpkgs.nixlore.dev>
In-Reply-To: <331807@nixpkgs.nixlore.dev>
References: <331807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331807#issuecomment-2265854002
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using the older version. I'll switch to unstable, which is what I normally run.

Whenever opening an issue, certify to build and test using `master` branch.

Also, test with `nix build` (instead of `nix-shell`).

FYI, `recoll` is building at `master`.
