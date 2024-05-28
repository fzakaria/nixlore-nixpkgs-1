From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Tue, 28 May 2024 00:22:11 +0000
Message-ID: <311770.c2134166297@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2134166297
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library name hack is for native freebsd, and I posted at length about not being able to figure out why it was necessary. I'm going to try again one more time to see if I can hack around it in stdenv-0 and have it magically be fixed in the final stdenv, but I'm not optimistic.
