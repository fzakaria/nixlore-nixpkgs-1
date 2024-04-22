From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Mon, 22 Apr 2024 22:30:33 +0000
Message-ID: <306077.c2071058728@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2071058728
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically, the PR is not about fixing builds, but bumping default Zig version to 0.12 (which should be in a separate PR), and marking builds [that succeed on Hydra](https://hydra.nixos.org/eval/1805832?filter=zig&compare=1805823&full=#tabs-still-succeed) as broken (which I don't really agree with).

Yeah I see what you're saying. By "fix" I meant fix non-reproducibility, as a non-reproducible build can't be relied upon to not break on an input update, but I guess it's not necessarily broken per se.

> The reason why builds are broken locally could, unfortunately, be obscure on macOS. I'm aware that having Xcode Command Line Tools, or even XQuartz installed, can break some builds.

Even with sandboxing? That's annoying.

> Instead of marking them as broken, I'd suggest seeing if the build works in a fresh macOS and Nix installation on a virtual machine.

Will do.
