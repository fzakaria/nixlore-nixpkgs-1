From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serious-sans: drop
Date: Mon, 27 Jan 2025 08:49:47 +0000
Message-ID: <377216.c2615155855@nixpkgs.nixlore.dev>
In-Reply-To: <377216@nixpkgs.nixlore.dev>
References: <377216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377216#issuecomment-2615155855
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add an according note to `nixos/doc/manual/release-notes/rl-2505.section.md`. It's also possible to just drop yourself as maintainer and leaving it without any designated maintainers for now, waiting for someone else to pick it up, but seeing the upstream name changed, updating it would involve changing the package name, build script, repository... making it essentially a new package. So I'm impartial to removing the font package vs leaving it without a maintainer.
