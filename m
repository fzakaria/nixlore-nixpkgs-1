From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-next: Init at 3.5.1
Date: Fri, 23 Aug 2024 12:08:38 +0000
Message-ID: <336735.r2257059113@nixpkgs.nixlore.dev>
In-Reply-To: <336735@nixpkgs.nixlore.dev>
References: <336735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336735#pullrequestreview-2257059113
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and Thanks and congratulations on your first contribution to Nixpkgs.

Looking over this, I'm not sure we need to provide a package for each minor version of Scala 3.

Generally I see this reserved for cases where we may need to override specific package's versions of a runtime/compiler to achieve a building or running package, an example of this is the go derivations and their usage in all-packages.nix. Also to note, the usage of go throughout Nixpkgs is extensive to the point that just overriding in go packages themselves would constitute a lot of reused code.

I'll defer to other maintainers for their opinions on something like this.
