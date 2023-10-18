From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sssd: 2.9.1 -> 2.9.2
Date: Wed, 18 Oct 2023 12:43:20 +0000
Message-ID: <261744.c1768373505@nixpkgs.nixlore.dev>
In-Reply-To: <261744@nixpkgs.nixlore.dev>
References: <261744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261744#issuecomment-1768373505
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good, tried building myself on x86_64-linux and aarch64-linux. Just need to wait for ofborg to confirm. Also, this is not required, but since you already have the PR open, could you please add aarch64-linux to the list of archs? It will be at lines 742 and 743 in `nixos/tests/all-tests.nix`. I've manually confirmed that they pass on aarch64-linux.
