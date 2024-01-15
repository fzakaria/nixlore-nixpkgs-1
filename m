From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: support for more writers
Date: Mon, 15 Jan 2024 11:51:48 +0000
Message-ID: <281039.c1892021403@nixpkgs.nixlore.dev>
In-Reply-To: <281039@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039#issuecomment-1892021403
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah you can run the test like this in a checkout of nixpkgs:
`nix-build . -A tests.writers`

although it seems like the pypy and fsharp tests are broken right now. maybe we should comment them out. also a comment (somwhere in the code) how to run the writers tests could be helpful :)
