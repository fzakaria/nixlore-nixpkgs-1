From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.networking.scripted.dhcpSimple is very flaky
Date: Mon, 02 Dec 2024 16:09:46 +0000
Message-ID: <360089.c2511966117@nixpkgs.nixlore.dev>
In-Reply-To: <360089@nixpkgs.nixlore.dev>
References: <360089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360089#issuecomment-2511966117
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run `nix-build . --no-out-link --fallback -A nixosTests.networking.scripted.dhcpSimple --check` on ac35b10 five times and couldn't reproduce this issue (the host system was built from the same commit, Ryzen 7 5700U CPU)
