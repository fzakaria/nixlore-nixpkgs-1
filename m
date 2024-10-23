From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 05:59:04 +0000
Message-ID: <350608.c2430980829@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430980829
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here that would cause infinite recursion.
> 
> We could name the python package something else, but what would be that name then? We could also just bring in `pkgs` and use `pkgs.ruff` to access the top-level, I guess.


How about `toPythonModule`? https://github.com/NixOS/nixpkgs/blob/035417ccc7b7b80d4bdc889d5a899a37458f65ba/doc/languages-frameworks/python.section.md?plain=1#L342-L359
