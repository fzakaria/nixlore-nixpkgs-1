From: "thomascft" <thomascft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Luau: installs libraries + headers
Date: Sat, 04 May 2024 19:00:37 +0000
Message-ID: <308906.c2094347910@nixpkgs.nixlore.dev>
In-Reply-To: <308906@nixpkgs.nixlore.dev>
References: <308906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308906#issuecomment-2094347910
X-GitHub-Login: thomascft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you check the difference in closure size with `nix path-info -Sh <DRV>` ? headers or libraries sometimes come out into different outputs to minimize closure size.

The libraries and headers now output to `$dev`.
Here's the new `nix path-info -Sh .#luau`
`evaluating derivation 'git+file:///home/thomas/Documents/code/nixpkgs#luau'/nix/store/1qk8rzpmvyyj35zshg8h320kzhp22vcp-luau-0.621	 53.0M`

Anything else I should do?
