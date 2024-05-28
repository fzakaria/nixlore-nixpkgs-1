From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Tue, 28 May 2024 02:42:21 +0000
Message-ID: <311770.c2134256803@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2134256803
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes per

> I spent a solid hour trying to root cause this issue and as far as I can tell some combination of the original code being broken *and the patches we've added clashing with the freebsd setup* is producing this.

I am crossing my fingers that it is the latter, and the problem is magically resolved.
