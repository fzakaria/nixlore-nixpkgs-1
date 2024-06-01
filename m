From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 01 Jun 2024 13:14:31 +0000
Message-ID: <311189.c2143446143@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#issuecomment-2143446143
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to build it using at least one of these:

- `nix build .#nixosTests.localsend`
- `nix-build -A nixosTests.localsend`
- `nix build -Lf nixos/tests/localsend.nix`

I don't think ofborg builds nixos tests, but I'm not 100% sure tbh
