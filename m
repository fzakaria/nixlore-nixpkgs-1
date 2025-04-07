From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 16:59:04 +0000
Message-ID: <393509.c2784010823@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2784010823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For
`nom-build --eval-system x86_64-linux -A nixVersions.stable.tests --keep-going`
I see a broken nixStatic, but that's not a new regression, so it's fine.
