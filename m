From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-04-24
Date: Sat, 03 May 2025 07:37:22 +0000
Message-ID: <401526.c2848487263@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526#issuecomment-2848487263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.dissect-cstruct` is regressing a test now
  /cc maintainer: @fabaff
  https://hydra.nixos.org/build/295647137
  I failed to find any reference to this test failure (e.g. upstream), and updating to 4.4 would even extend the failing set.  I wouldn't consider this a merge blocker, but -review says that over 200 jobs depend on it.
  https://github.com/fox-it/dissect.cstruct/commit/b6c73136828fc2ae59b51d1f68529002d7c37131
  bd231d12c359
