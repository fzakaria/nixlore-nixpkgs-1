From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python3Packages.python-mapnik: disable more failing tests
Date: Wed, 06 Dec 2023 09:13:26 +0000
Message-ID: <272412.c1842481152@nixpkgs.nixlore.dev>
In-Reply-To: <272412@nixpkgs.nixlore.dev>
References: <272412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272412#issuecomment-1842481152
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272412` at 8f5740d6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python310Packages.python-mapnik
- python311Packages.python-mapnik

--------

Result of `nixpkgs-review pr 272412` at 8f5740d6 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.python-mapnik <https://gist.github.com/natsukium/3ffca02339b7db3feec524ea67631618>
- python311Packages.python-mapnik <https://gist.github.com/natsukium/dd3d92023397f3eb247d68f0f4441930>
