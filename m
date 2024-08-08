From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Thu, 08 Aug 2024 09:52:53 +0000
Message-ID: <331384.c2275417552@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2275417552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> How about just `lib.mapRecursiveCond`?

There's still potential for more to be transformed: function return values, so this name may be too general. I don't think it aligns particularly well with the goal of the function, so how about `lib.mapDataRecursiveCond` instead?
It does cover all the non-"atomic" Nix types that are data.



> fine to put it under `lib.attrsets` though

I agree. I wouldn't mind something like `lib.data` or `lib.generic`, but that needs a bit more thought put into it: which other kinds of functions would fit there?
Something to think about, but perhaps not part of this PR.
