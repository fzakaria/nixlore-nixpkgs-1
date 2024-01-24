From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random programs.k9s.skin error
Date: Wed, 24 Jan 2024 19:46:43 +0000
Message-ID: <283488.c1908807873@nixpkgs.nixlore.dev>
In-Reply-To: <283488@nixpkgs.nixlore.dev>
References: <283488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283488#issuecomment-1908807873
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to that, you are likely using a styling module (like [Stylix](https://github.com/danth/stylix/blob/81de262bf170ce4152950402e17eba1453a3ebfe/modules/k9s/hm.nix#L10)) that is (currently) still set to use this old option.
