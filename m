From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers-list: create a field `inactivityReason`
Date: Sat, 11 May 2024 16:17:52 +0000
Message-ID: <310759.c2105944755@nixpkgs.nixlore.dev>
In-Reply-To: <310759@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759#issuecomment-2105944755
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

Routinely I am bumping on code maintained by inactive people. https://github.com/NixOS/nixpkgs/issues/290642

Recently I am refactoring SDL and Guile libraries, and it is not hard to find people that are at least two years away from Nixpkgs.

It would be easier to have some help from Nixpkgs machinery to detect them.

----------

> If they are marked passively, they may not want to be disturbed, but this behavior may lead to more inactivity. 

The idea is to mark cases of long term inactivity. 
Also they are also free to return, just by updating the field.

> It's good to use this to remind the maintainer or help remove inactive ones, but it also deserves more consideration.

Agreed.
