From: "thomascft" <thomascft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Luau: installs libraries + headers
Date: Sat, 04 May 2024 15:14:31 +0000
Message-ID: <308906.c2094254239@nixpkgs.nixlore.dev>
In-Reply-To: <308906@nixpkgs.nixlore.dev>
References: <308906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308906#issuecomment-2094254239
X-GitHub-Login: thomascft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you check the difference in closure size with `nix path-info -Sh <DRV>` ? headers or libraries sometimes come out into different outputs to minimize closure size.

Sure thing!
`nix path-info -Sh .#luau`
`/nix/store/hqv3fpyc2yviarih9bbdxc8rpv4qyi53-luau-0.621	 78.2M`
