From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: refactor custom busted nlua checkPhases; {busted, nlua}: add meta.mainProgram
Date: Sun, 17 Nov 2024 16:35:19 +0000
Message-ID: <356736.c2481358646@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736#issuecomment-2481358646
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> question: wouldn't it be better to propagate the `nativeCheckInputs` to the vim plugin, for example in the `neovimUtils.buildNeovimPlugin` function? Asking, because we will probably want to fix luarocks-nix to add a luarocks package's `test_dependencies` to the `nativeCheckInputs`.

Yeah, ideally that would work. I just wasn't familiar with those enough, yet. I can take a look.
