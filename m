From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.coiled: fix license
Date: Mon, 28 Apr 2025 16:13:04 +0000
Message-ID: <402534.c2835779941@nixpkgs.nixlore.dev>
In-Reply-To: <402534@nixpkgs.nixlore.dev>
References: <402534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402534#issuecomment-2835779941
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We found an empty LICENSE file using the following command.
> `tar -xOf (nix build nixpkgs#python3Packages.coiled.src --no-link --print-out-paths) coiled-1.90.4/LICENSE`
> If this package is intended to be licensed under the BSD 3-Clause license, this file should be replaced with the proper license text.

Thanks @natsukium !

Yes it should be there, but at the same time it's not surprising to me given the source code is not public so possibly a license file hasn't been added to private repo/project, ideally it should have be there in the `pyproject.toml` .
