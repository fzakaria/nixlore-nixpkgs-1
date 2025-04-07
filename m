From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 16:19:58 +0000
Message-ID: <393509.c2783915184@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2783915184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes on aarch64-darwin:

nom-build -A nixVersions.stable.tests  4.10s user 1.39s system 0% cpu 15:40.26 total
