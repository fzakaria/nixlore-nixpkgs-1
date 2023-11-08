From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Wed, 08 Nov 2023 22:34:49 +0000
Message-ID: <266284.c1802786768@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284#issuecomment-1802786768
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe more correct because it doesn't involve a transformation

Not sure if we're quite on the same page about why I want this. It's a pedagogical issue for users, rather than anything about transformation as such. I don't want users supplying path-types to other options and being extra surprised and confused later when it copies to the nix store. After all, they already "found out it doesn't do that" from the behavior of this option. Consistency in behavior, and ease of learning the ecosystem's patterns, is what I'm going for.

> probably less clear for the user trying to understand what the option does. At least, the type path conveyed the meaning that the user should enter the path to a file here.

This can be fixed by altering the type itself to have a different `description`, if we feel it's important.
