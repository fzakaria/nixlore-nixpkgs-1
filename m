From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Thu, 17 Oct 2024 00:05:35 +0000
Message-ID: <348925.c2418187539@nixpkgs.nixlore.dev>
In-Reply-To: <348925@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#issuecomment-2418187539
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to point out that overriding `buildGoModule` in `all-packages.nix` is the documented way of doing things and not _just_ the status quo.

Even so in `pkgs/by-name`.

See <https://github.com/NixOS/nixpkgs/blob/f67841950fe8e33ae6597cc2dac1bc179c3c2627/pkgs/by-name/README.md#changing-implicit-attribute-defaults>.

Please move your override accordingly.
