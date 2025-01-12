From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610
Date: Sun, 12 Jan 2025 23:24:24 +0000
Message-ID: <371038.c2585961527@nixpkgs.nixlore.dev>
In-Reply-To: <371038@nixpkgs.nixlore.dev>
References: <371038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371038#issuecomment-2585961527
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done. While best practices are nice, I must say that this seems like an awful lot of nitpicking for a change that's supposed to do nothing.

I agree, the nits here greatly increased the scope of the PR causing unnecessary contribution friction. Personally I try to limit myself to ensuring the lines touched by the PR don't introduce new breaks of convention. Only if the PR scope is "refactor" or "modernize" will I nit pre-existing issues.
