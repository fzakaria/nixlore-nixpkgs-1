From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Thu, 22 Aug 2024 02:52:48 +0000
Message-ID: <336082.c2303575528@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2303575528
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should note that it is commonly expected to have certain attribute structure inside flake outputs. This expectation is also a part of `nix flake check`.

This is fair enough and would definitely break something out there if this was changed.

I did ask @NobbZ about this behaviour in discord
> Interesting. Yeah, probably an oversight, but I am not aware of an issue reported.
> Even though I consider it a misconception on your side to have the subattribures or nonstandard attr paths, the CLI definitely should allow for it.

We can probably close this ticket if it's undesirable and I can use some workarounds for now.
