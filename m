From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.21 -> 0.0.23
Date: Sun, 24 Nov 2024 08:20:38 +0000
Message-ID: <358324.c2495868275@nixpkgs.nixlore.dev>
In-Reply-To: <358324@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324#issuecomment-2495868275
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fudge, ofborg is getting the same error I was initially getting with `Error: 'pnpmDeps' must be set when using pnpmConfigHook.`

So it must only have been working locally because I had my store pre-populated with something from the successful build... I'll just drop the last commit for now because this is @$#@%@ supposed to be a bug fix release and I've already sunk way too much time into it than I should have.
If someone wants to look the "bring pnpmDeps in the go module" commit is available at https://github.com/martinetd/nixpkgs/commits/rmfakecloud_gopnpm/
