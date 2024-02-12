From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] glibc: 2.38-27 -> 2.38-44
Date: Mon, 12 Feb 2024 12:54:11 +0000
Message-ID: <285329.c1938627111@nixpkgs.nixlore.dev>
In-Reply-To: <285329@nixpkgs.nixlore.dev>
References: <285329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285329#issuecomment-1938627111
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see how limiting the size of argv[0] in a wrapper can cover a memory corruption in qsort. What's the PR you are talking about? @PaulGrandperrin
