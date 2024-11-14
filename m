From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig
Date: Thu, 14 Nov 2024 12:22:03 +0000
Message-ID: <353702.c2476219210@nixpkgs.nixlore.dev>
In-Reply-To: <353702@nixpkgs.nixlore.dev>
References: <353702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353702#issuecomment-2476219210
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m thinking I may be confused?
The `staging-next` build of [zig.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/staging-next/zig.aarch64-darwin) succeeded [three days ago](https://hydra.nixos.org/build/277950249), but when that was merged into `master` a few hours ago the [resulting evaluation](https://hydra.nixos.org/eval/1809948?filter=zig.aarch64-darwin&compare=1809941&full=) still contained the [zig.aarch64-darwin job that failed](https://hydra.nixos.org/build/276757858) 15 days ago?
