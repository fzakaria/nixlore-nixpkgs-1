From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Sat, 06 Apr 2024 17:11:10 +0000
Message-ID: <302147.c2041141213@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2041141213
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont know if it's an ideal we should strive for as it's pretty hypthetical in the current state of the ecosystem but it should be nice if we could just run `luarocks test` for all lua packages.

Do you think it's something achievable with haskell-tools-nvim ? it might already be the case I haven't tested.
Adding a .busted file that sets lua=nlua might be enough ? https://lunarmodules.github.io/busted/#overview
`luarocks test` wil detect the file and run busted automatically ?
