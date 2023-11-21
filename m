From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: use LLVM 12
Date: Tue, 21 Nov 2023 08:52:57 +0000
Message-ID: <268395.c1820484862@nixpkgs.nixlore.dev>
In-Reply-To: <268395@nixpkgs.nixlore.dev>
References: <268395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268395#issuecomment-1820484862
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to do it inside the package.  During the (sadly many) prior times oclgrind was pinned to an older LLVM, it was done in all-packages.nix.
