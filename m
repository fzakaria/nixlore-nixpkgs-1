From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpadneo
Date: Wed, 18 Dec 2024 15:35:49 +0000
Message-ID: <366090.c2551636868@nixpkgs.nixlore.dev>
In-Reply-To: <366090@nixpkgs.nixlore.dev>
References: <366090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366090#issuecomment-2551636868
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @adam248! What are you setting your kernel to? It looks like e8c38b73aeb2 from your `nix-info` output doesn't include v6.12, and I'm still able to build xpadneo on the latest kernels in e8c38b73aeb2.

I also just tried the latest revision of nixos-unstable 3566ab7246670a43abd2ffa913cc62dad9cdf7d5 and nixpkgs-unstable 71a6392e367b08525ee710a93af2e80083b5b3e2, and both seem to build on linux 6.12.

It's possible it was just broken on an earlier commit and might be fixed on the latest.
