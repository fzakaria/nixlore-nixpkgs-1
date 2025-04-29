From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tree-sitter-grammars.tree-sitter-*
Date: Tue, 29 Apr 2025 17:53:12 +0000
Message-ID: <402677.c2839731351@nixpkgs.nixlore.dev>
In-Reply-To: <402677@nixpkgs.nixlore.dev>
References: <402677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402677#issuecomment-2839731351
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, dynamic linkers' fault, gotta expose `grammarDrv` through `DYLD_LIBRARY_PATH`
