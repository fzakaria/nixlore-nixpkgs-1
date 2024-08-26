From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kanidm: fix systemd service type
Date: Mon, 26 Aug 2024 18:30:18 +0000
Message-ID: <337527.c2310817378@nixpkgs.nixlore.dev>
In-Reply-To: <337527@nixpkgs.nixlore.dev>
References: <337527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337527#issuecomment-2310817378
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been tested as functional via my [custom module](https://github.com/TheRealGramdalf/nixos/blob/566026acde5d01f8af136c02dc38a6de152964d7/mods/nixos/kani.nix) with kanidm v1.2.3, so I'm not sure how it will work on v1.3.x especially with regard to https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2292551798
