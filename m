From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig
Date: Thu, 14 Nov 2024 12:02:17 +0000
Message-ID: <353702.c2476173107@nixpkgs.nixlore.dev>
In-Reply-To: <353702@nixpkgs.nixlore.dev>
References: <353702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353702#issuecomment-2476173107
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `staging-next` [was merged](https://github.com/NixOS/nixpkgs/pull/354201) a few hours ago, but (if I’m reading hydra correctly) I believe the [resulting evaluation](https://hydra.nixos.org/eval/1809948?filter=zig.aarch64-darwin&compare=1809941&full=) unfortunately still has a [broken zig build](https://hydra.nixos.org/build/276757858) on darwin.
