From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2, rename, reformat, add NIST tests
Date: Mon, 08 Jul 2024 09:26:07 +0000
Message-ID: <325294.c2213504701@nixpkgs.nixlore.dev>
In-Reply-To: <325294@nixpkgs.nixlore.dev>
References: <325294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325294#issuecomment-2213504701
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you split the file move into another commit, and do it with `git mv`?
> 
> That way we don't lose all the history.

Done. I erroneously assumed the history was there, but you are right, it was lost as it was tracked as a file delete. Not anymore now that the file move is in its own commit.
