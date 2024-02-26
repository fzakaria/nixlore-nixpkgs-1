From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: add new compiler version 9.8.2
Date: Mon, 26 Feb 2024 16:23:35 +0000
Message-ID: <291535.c1964568136@nixpkgs.nixlore.dev>
In-Reply-To: <291535@nixpkgs.nixlore.dev>
References: <291535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291535#issuecomment-1964568136
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no clue why that is. As far as I can tell, both builds should fail or both builds should succeed.

We have a conditional patch for 9.8.1 hadrian addressing this issue which was supposed to be fixed for 9.8.2 I've extended the range of the patch in 2d02d0d463358f591657d8b9904f4adfe9c69d2f which also fixes bootstrap on armv7l-linux and powerpc64l-linux (sorta) again.
