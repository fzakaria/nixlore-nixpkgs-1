From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Mon, 27 May 2024 17:36:38 +0000
Message-ID: <311770.c2133870247@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2133870247
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I think this is good now. I cross compiled this (copy the package to a new directory on `master` to avoid mass rebuild) to FreeBSD and build for Linux, and it built fine in both. I had no need for the library name hack thing, so I just removed it.

@alyssais or @SuperSandro2000, do you want to do a final review then?
