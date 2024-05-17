From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Fri, 17 May 2024 02:07:48 +0000
Message-ID: <312273.c2116498260@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116498260
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @birkb is there an easy way to determine the `vendorHash` value locally?

Set it to fakeHash, then run `nix-build -A ko` in your nixpkgs repository - it'll try to build the package locally, and show the resulting hash mismatch, which gives you the new value.

I don't believe there's a tool similar to nix-prefetch-url for the vendor hash.
