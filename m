From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.8.0
Date: Fri, 23 Aug 2024 23:29:58 +0000
Message-ID: <336799.c2307922998@nixpkgs.nixlore.dev>
In-Reply-To: <336799@nixpkgs.nixlore.dev>
References: <336799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336799#issuecomment-2307922998
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix --version
> nix (Nix) 2.25.0pre20240820_af26fe3`
> ```

Yeah, no, this is https://github.com/NixOS/nix/pull/11300 already causing regressions.

I am not willing to apply fixes for CppNix pre-release _"[Probably good to test and look around in Nixpkgs for anything that might depend on this](https://github.com/NixOS/nix/pull/11300#issuecomment-2297890362)"_-merged stuff.

This should be fixed at an entirely different level, not on a per-package basis.

Do whatever with this, closing.
