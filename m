From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Release 24.05: update hercules ci packages
Date: Thu, 13 Jun 2024 14:02:02 +0000
Message-ID: <319390.c2165767960@nixpkgs.nixlore.dev>
In-Reply-To: <319390@nixpkgs.nixlore.dev>
References: <319390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319390#issuecomment-2165767960
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is probably wise to rebase this onto `staging-next-24.05` and  merging it into that branch. A backport of #312934 is in `staging-next-24.05` atm and I have no clue how the changes will interact.
