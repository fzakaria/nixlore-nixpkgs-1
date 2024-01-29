From: "MarkoMin" <MarkoMin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Mon, 29 Jan 2024 06:04:23 +0000
Message-ID: <279591.c1914019086@nixpkgs.nixlore.dev>
In-Reply-To: <279591@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#issuecomment-1914019086
X-GitHub-Login: MarkoMin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bumped it to the next version. `els_dap` seems like it won't get fixed any time soon, so I guess shipping it as a separate package is OK (it's only for debug purposes). Should I document it somewhere that from `0.50.0` `els_dap` binary is not shipped with this package?
