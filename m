From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Fri, 11 Apr 2025 16:33:16 +0000
Message-ID: <392737.c2797417841@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2797417841
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked this as ready to review since I believe I've got something that works reliably-enough now.

The fixed output derivation for yarn still isn't ideal, but it seems to be consistent, and it matches what some other packages are doing (i.e. [mastodon](https://github.com/NixOS/nixpkgs/blob/fa1956213348379e77bd15348f79ddcd659c1ccf/pkgs/servers/mastodon/yarn.nix)).
