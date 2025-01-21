From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guix: set proxy env vars for guix-daemon
Date: Tue, 21 Jan 2025 09:16:23 +0000
Message-ID: <373948.c2604122032@nixpkgs.nixlore.dev>
In-Reply-To: <373948@nixpkgs.nixlore.dev>
References: <373948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373948#issuecomment-2604122032
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why ofborg skipped testes on x86_64-linux and aarch64-linux but tests are passed on my x86_64-linux machine using this command `nix build -Lv --include nixpkgs=$PWD --file . guix.tests.guix`.
