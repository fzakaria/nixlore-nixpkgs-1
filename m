From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 14:56:07 +0000
Message-ID: <312268.c2125012925@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2125012925
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test that and we can reduce the scope of this PR to fixing the font setup.

Though, the option `programs.steam.extraPackages` is needed insetad of override package, in case of user would like to do other things to steam.
