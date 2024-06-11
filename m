From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: Fix darwin build
Date: Tue, 11 Jun 2024 12:13:14 +0000
Message-ID: <319014.r2110244233@nixpkgs.nixlore.dev>
In-Reply-To: <319014@nixpkgs.nixlore.dev>
References: <319014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319014#pullrequestreview-2110244233
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your effort!

I don't have a MacBook with up-to-date MacOS at hand - so I can't test your changes.

Please have a look into the project's [flake.nix](https://github.com/dune3d/dune3d/blob/48b24ec90732929148589ab11b354bb2c0497891/flake.nix). It already has support for Darwin and might give you some inspiration.

See my comments down below:
