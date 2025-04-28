From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.coiled: fix license
Date: Mon, 28 Apr 2025 14:38:19 +0000
Message-ID: <402534.c2835475932@nixpkgs.nixlore.dev>
In-Reply-To: <402534@nixpkgs.nixlore.dev>
References: <402534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402534#issuecomment-2835475932
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We found an empty LICENSE file using the following command.
`tar -xOf (nix build nixpkgs#python3Packages.coiled.src --no-link --print-out-paths) coiled-1.90.4/LICENSE`
If this package is intended to be licensed under the BSD 3-Clause license, this file should be replaced with the proper license text.
