From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 15:18:17 +0000
Message-ID: <311836.c2112837471@nixpkgs.nixlore.dev>
In-Reply-To: <311836@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#issuecomment-2112837471
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais 

> How come we're using NetBSD make and working around its differences instead of just building OpenBSD make?

OpenBSD doesn't have any `tools/compat` or similar way to build its programs with host platform != OpenBSD. So rather than fight hard to build the `nativeBuildInputs` we'd need, we just cut the Gordian knot and used NetBSD ones.

I am still chuckling about this :)
