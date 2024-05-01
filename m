From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncdu on Darwin
Date: Wed, 01 May 2024 21:03:34 +0000
Message-ID: <287861.c2089136788@nixpkgs.nixlore.dev>
In-Reply-To: <287861@nixpkgs.nixlore.dev>
References: <287861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287861#issuecomment-2089136788
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig is building properly on darwin since version 0.12, which is the new pinned dependency for ncdu since https://github.com/NixOS/nixpkgs/pull/307243. [Hydra has successfully built and cached ncdu on macOS as well](https://hydra.nixos.org/eval/1806026?filter=ncdu&compare=1806018&full=), so this issue is fixed on unstable.

We probably won't be backporting this fix to 23.11 (for which we still have https://github.com/NixOS/nixpkgs/issues/290512), but as 24.05 is just around the corner, it will land in there.
