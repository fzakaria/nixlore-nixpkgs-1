From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 22:53:24 +0000
Message-ID: <403106.c2843614058@nixpkgs.nixlore.dev>
In-Reply-To: <403106@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#issuecomment-2843614058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this beg the question of whether rocmPackages.clr.meta.platforms is correct, given it has some unsupported transitives?

I think that is outside the scope of this change and something that the rocm maintainers should be able to explain.

The condition is here to make frigate build on aarch64-linux at all, at the price of rocm support.
