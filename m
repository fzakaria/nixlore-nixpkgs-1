From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Wed, 21 Aug 2024 10:16:52 +0000
Message-ID: <336082.c2301686569@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2301686569
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like a possible oversight in the CLI, as it should allow for the usage of subattributes or nonstandard attribute paths.

I should note that it is commonly expected to have certain attribute structure inside flake outputs. This expectation is also a part of `nix flake check`.
