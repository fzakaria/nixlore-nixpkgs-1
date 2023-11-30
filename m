From: "WWeapn" <WWeapn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 4.25.0 -> 4.29.0
Date: Thu, 30 Nov 2023 08:59:53 +0000
Message-ID: <270422.c1833351689@nixpkgs.nixlore.dev>
In-Reply-To: <270422@nixpkgs.nixlore.dev>
References: <270422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270422#issuecomment-1833351689
X-GitHub-Login: WWeapn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is this fanficfare.dist?

That just contains the wheel file and is part of the Python build process. See [here](https://github.com/NixOS/nixpkgs/blob/7806451991c6ec7c174e88ec029660e68993d4e2/pkgs/development/interpreters/python/mk-python-derivation.nix#L124) and [here](https://github.com/NixOS/nixpkgs/blob/7806451991c6ec7c174e88ec029660e68993d4e2/pkgs/development/interpreters/python/mk-python-derivation.nix#L285),
