From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal install cd.iso can't be built with `nixpkgs.config.contentAddressedByDefault = true;`
Date: Mon, 16 Oct 2023 23:36:04 +0000
Message-ID: <261512.c1765427745@nixpkgs.nixlore.dev>
In-Reply-To: <261512@nixpkgs.nixlore.dev>
References: <261512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261512#issuecomment-1765427745
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of other ways it could be worked around, unless a builtin is made.

Lots of possible CA breakages with these checks
`isStorePath`
`hasPrefix.+storeDir`
`match.+storeDir`
