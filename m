From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 09:01:11 +0000
Message-ID: <311770.c2111954067@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2111954067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais upstream is really dead for years.
There is another patch in https://sourceforge.net/p/expect/patches/24/ we could apply which maybe fixes the implicit function declaration
Maybe we can also borrow patches from fedora https://src.fedoraproject.org/rpms/expect/tree/rawhide

but I doubt that upstreaming here will be a fruitful way.
