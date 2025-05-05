From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.virtualenv-clone: fix tests
Date: Mon, 05 May 2025 17:53:51 +0000
Message-ID: <404248.c2851858638@nixpkgs.nixlore.dev>
In-Reply-To: <404248@nixpkgs.nixlore.dev>
References: <404248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404248#issuecomment-2851858638
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient thanks for the hint, but I don't think I'm comfortable making changes that I can't test.
I know I can emulate `aarch64-linux`, but `aarch64-darwin` I assume I can't. (or can I?)

(also, why would this be a problem _only_ on darwin? it's not like the concept of tempdirs is platform specific or anything, right?)
