From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golink: 0-unstable-2024-01-26 -> 1.0.0
Date: Tue, 04 Feb 2025 04:33:32 +0000
Message-ID: <378928.c2632799666@nixpkgs.nixlore.dev>
In-Reply-To: <378928@nixpkgs.nixlore.dev>
References: <378928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378928#issuecomment-2632799666
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, another package has had exactly this issue and is carrying a patch for it.

https://github.com/NixOS/nixpkgs/blob/6b0c71abc38ec2fbdd9f5fd83a2518b3326ab908/pkgs/by-name/te/temporal-cli/package.nix#L25

https://github.com/NixOS/nixpkgs/blob/6b0c71abc38ec2fbdd9f5fd83a2518b3326ab908/pkgs/by-name/te/temporal-cli/darwin-sandbox-fix.patch

I could apply this same patch over the top of this.
