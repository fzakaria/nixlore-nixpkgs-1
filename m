From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Wed, 19 Feb 2025 21:31:00 +0000
Message-ID: <376590.c2669804721@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2669804721
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is hasn't been any further feedback. From what I understand, the following options are on the table:

1) Keep/merge my PR as is
2)  Adapt my PR and include my proposal from [here](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630277819) to fix the Python code, too. My understanding is that this [comment](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630406913) suggests this (does it?).
3) Do not adapt `fetchgit` as suggested in my PR but rather fix the Bash code (as suggested [above](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2631136498), reasoning also [above](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630590573))

4) Same as 3) but include 2), too
5) Last sentence in this [comment](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2631136498), suggest to get rid (part of?) of the BASH code and invoke Python instead (although, from the comment, it is not clear to me how to handle the original issue with dangling symlinks).
   (I wouldn't know how to do this.)
6) Same as 5 but include 2), too.

Not sure I gathered everything correctly and I don't want to complicate things too much. My gut feeling is that nobody wants to go forward here so I hoped to give some help for someone else to take a decision.
