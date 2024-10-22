From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-tactical: init at unstable-2022-02-15
Date: Tue, 22 Oct 2024 21:29:52 +0000
Message-ID: <349179.c2430346748@nixpkgs.nixlore.dev>
In-Reply-To: <349179@nixpkgs.nixlore.dev>
References: <349179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349179#issuecomment-2430346748
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow `unstable-2022-02-15` that's pretty old, are you sure we want this?

It's a research grade software so I guess being this old is not too surprising 😂? As for my reasons adding this to nixpkgs
- [Perennial](https://github.com/mit-pdos/perennial) (a well known concurrent system verification tool/library) depends on this #349328
- Tactics are meant to be reused, even though they are old
- Folks using Nix to manage Coq dependencies might appreciate more Coq modules being packaged upstream so they can use them directly
