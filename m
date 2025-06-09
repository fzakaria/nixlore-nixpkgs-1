From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.*.ghcWithPackages: broken on macOS
Date: Mon, 09 Jun 2025 22:45:19 +0000
Message-ID: <415436.c2957206995@nixpkgs.nixlore.dev>
In-Reply-To: <415436@nixpkgs.nixlore.dev>
References: <415436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415436#issuecomment-2957206995
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [#411741](https://github.com/NixOS/nixpkgs/pull/411741) caused this issue to appear. Proposed Fixes are #415434 and https://github.com/NixOS/nixpkgs/pull/414242.

Maybe we should first revert the original change until we can figure out what is going on.
