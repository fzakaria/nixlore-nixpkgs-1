From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiProlog: 9.2.5 -> 9.2.6, update dependencies
Date: Thu, 25 Jul 2024 14:30:12 +0000
Message-ID: <329891.c2250472658@nixpkgs.nixlore.dev>
In-Reply-To: <329891@nixpkgs.nixlore.dev>
References: <329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329891#issuecomment-2250472658
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to do some force pushes for two issues
- the SWI-Prolog changelog showed that a feature was backported that allows us to cut the explicit dependency to a compiler. I integrated this.
- Subsequently, I had to change this integration to do the right thing on darwin (select clang/clang++ instead of gcc/g++)
