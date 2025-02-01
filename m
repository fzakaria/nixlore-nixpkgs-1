From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.78.1 -> 1.80.0
Date: Sat, 01 Feb 2025 10:17:01 +0000
Message-ID: <378141.r2588310408@nixpkgs.nixlore.dev>
In-Reply-To: <378141@nixpkgs.nixlore.dev>
References: <378141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378141#pullrequestreview-2588310408
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the source hash manually using nix-prefetch-github.

I checked the repository https://github.com/tailscale/tailscale/releases to ensure that the tag `v1.80.0` belongs to the official repository.

The store path of `goModules` gets invalidated as the main `version` changes. It's build should be enough to prove that `vendorHash` is up-to-date.
