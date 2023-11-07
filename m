From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 23:52:43 +0000
Message-ID: <265964.c1800439561@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1800439561
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What about `whenExists`?
> 
> Also doesn't indicate what happens when it exists.

I'm used to Haskell's `when` which "does" nothing when false. It could be read as "only when exists", with the implied alternative of nothing (empty).



> `mayBeMissing`

Correct, but I predict 50% will mistype.
