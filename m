From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package set standardization
Date: Tue, 08 Aug 2023 17:44:37 +0000
Message-ID: <295031.c1988792801@nixpkgs.nixlore.dev>
In-Reply-To: <295031@nixpkgs.nixlore.dev>
References: <295031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295031#issuecomment-1988792801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x.pkgs` is bad because package sets within derivations are not spliced
https://github.com/NixOS/nixpkgs/issues/211340

https://github.com/NixOS/nixpkgs/issues/211340#issuecomment-1651120899
> I think about 8 years ago I introduced this and it has been a clear mistake. Since then this pattern was copied throughout. We should indeed go to pythonPackages and also move the helpers such as buildEnv and withPackages into the package set
