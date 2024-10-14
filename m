From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add systemd units to the right location
Date: Mon, 14 Oct 2024 21:59:40 +0000
Message-ID: <348368.c2412407399@nixpkgs.nixlore.dev>
In-Reply-To: <348368@nixpkgs.nixlore.dev>
References: <348368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348368#issuecomment-2412407399
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were these not already in the right location? NixOS symlinks them to `$out/share` because `$out/lib` is a standard location that is *incorrect* on NixOS, no? Did i misunderstand this? see also https://github.com/sodiboo/niri-flake/commit/a242626ab62f5deb2f4ee77a30c158b21bd279df which is the original source for why this package in nixpkgs copied to `$out/share` (after like 2-3 games of Packaging Copy-Paste Telephone)
