From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.4.3 -> 1.14.5
Date: Mon, 07 Oct 2024 06:19:30 +0000
Message-ID: <345946.c2395999937@nixpkgs.nixlore.dev>
In-Reply-To: <345946@nixpkgs.nixlore.dev>
References: <345946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345946#issuecomment-2395999937
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `pdi`: @GaetanLepage

My [very fancy patch](https://github.com/NixOS/nixpkgs/blob/f85a2d005e83542784a755ca8da112f4f65c4aa4/pkgs/by-name/pd/pdi/package.nix#L44-L49) to make `pdi` correctly identify 4-number long version is now failing with this new 3-number long version number.

This should definitely made more robust... For now, you can simply remove this entire snippet from the `pdi` derivation and it will be enough.
