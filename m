From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 21:15:48 +0000
Message-ID: <373201.c2585919191@nixpkgs.nixlore.dev>
In-Reply-To: <373201@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#issuecomment-2585919191
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, nixpkgs.source option in nixos is an interesting approach to pin nixpkgs for a given nixos configuration.
> I found several issues with your implementation of it.

Thank you for reviewing!

> in nixos-rebuild.sh, there is also one more instance of getting nixpkgs from nix path in line 646 (after changes). I think you forgot about that occurence.

Yes, I missed it because I was looking only for the angle brackets syntax.
