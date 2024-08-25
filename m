From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sun, 25 Aug 2024 13:41:54 +0000
Message-ID: <333953.c2308848878@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308848878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very much in favor of this, but wouldn't it almost be better to integrate it into Nix(CPP) itself? I'd venture to guess it fits the bill for a `builtin`.

I think in general we only need builtins if a non-builtin would be too inefficient, which I don't think is the case here :)



> oh, crap. Did I forgot to actually make it usable?

Nah, it was just only usable as `lib.meta.licensesSpdx` before, but it's standard practice to expose most `lib` functions under `lib.*` as well
