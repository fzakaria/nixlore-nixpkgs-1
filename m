From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Tue, 29 Oct 2024 20:42:29 +0000
Message-ID: <351013.c2445291257@nixpkgs.nixlore.dev>
In-Reply-To: <351013@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#issuecomment-2445291257
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like CXXFLAGS weren't passed to the compiler. I try with NIX_CFLAGS_COMPILE. But if you know how to pass this to clang, don't hold back pls. For now, I put this PR in draft.
