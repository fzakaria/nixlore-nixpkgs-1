From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm repl: "elm: freeHaskellFunctionPtr: not for me, guv!"
Date: Thu, 28 Dec 2023 13:50:29 +0000
Message-ID: <277156.c1871196084@nixpkgs.nixlore.dev>
In-Reply-To: <277156@nixpkgs.nixlore.dev>
References: <277156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277156#issuecomment-1871196084
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working fix which goes hand in head with update of ghc for building elm. The problem is that there are many intricate dependencies in all the elmPackages and the code quality of elm/default.nix is abysmal so it will still require significant amount of effort to get the fix in without breaking other packages and with adding the minimal necessary tech debt onto the existing pile.
