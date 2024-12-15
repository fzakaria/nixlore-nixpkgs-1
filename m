From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: use tag in version output to match upstream pre build binaries
Date: Sun, 15 Dec 2024 08:01:22 +0000
Message-ID: <365264.c2543545659@nixpkgs.nixlore.dev>
In-Reply-To: <365264@nixpkgs.nixlore.dev>
References: <365264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365264#issuecomment-2543545659
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double-checked that this compiles and adds the `v` to `rclone version` as expected, via `nix shell github:NixOS/nixpkgs/79485aa5919759a611a36851948f9bc24e52ff34#rclone` (not sure what the "official" way to do it is, but I'm hoping the CI will take care of the rest).
