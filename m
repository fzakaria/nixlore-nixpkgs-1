From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Support building `aflplusplus` on macOS
Date: Mon, 25 Nov 2024 12:12:19 +0000
Message-ID: <293605.c2497849695@nixpkgs.nixlore.dev>
In-Reply-To: <293605@nixpkgs.nixlore.dev>
References: <293605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293605#issuecomment-2497849695
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be willing to help out with an M1 Mac :^)

AFL++ is a pretty big project though, so I'd probably need a bit of guidance with regards to how the different components relate to each other. My initial attempt at an `aarch64-darwin` derivation  is compiling but complains about a missing  `compiler-rt.o` at runtime.

@Mindavi @madsmtm
