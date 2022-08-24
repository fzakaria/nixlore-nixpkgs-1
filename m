From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Wed, 24 Aug 2022 13:22:00 +0000
Message-ID: <295040.c1988794323@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1988794323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paused for now as most people seem to agree that this is not that important to fix.

This was discussed in these meetings:
- https://github.com/nixpkgs-architecture/meetings/blob/master/2022-07-20.md
- https://github.com/nixpkgs-architecture/meetings/blob/master/2022-08-03.md
- A bit in https://github.com/nixpkgs-architecture/meetings/blob/master/2022-08-17.md

Some relevant links:
- @gytis-ivaskevicius demonstrates a replacement of bash with Ruby: https://github.com/gytis-ivaskevicius/nix-reinventing-the-wheel
- An RFC to switch from bash to oil shell: https://github.com/NixOS/rfcs/pull/99
  - In our meetings this was deemed a bad idea for now because of Oil shell not being stable and mature enough
- An idea by @YorikSar to allow system-agnostic builders in Nix using [WASM/WASI](https://wasi.dev/): https://github.com/NixOS/nix/issues/6697
