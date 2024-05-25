From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.135.2 -> 0.136.2
Date: Sat, 25 May 2024 07:38:22 +0000
Message-ID: <313886.c2131071223@nixpkgs.nixlore.dev>
In-Reply-To: <313886@nixpkgs.nixlore.dev>
References: <313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313886#issuecomment-2131071223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the same test that failed for me on ubuntu -- which curiously enough I'm not getting on nixos-unstable.

Indeed, although it builds fine on all my NixOS systems, it seems to fail in both Hydra and non-NixOS hosts... No idea why.
Maybe we should just disable that test.
