From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nbqa: add passthru.withTools
Date: Sun, 22 Sep 2024 22:06:28 +0000
Message-ID: <343632.c2366985097@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632#issuecomment-2366985097
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I didn't apply nixfmt for now in order to keep the diff minimal. Any suggestion for making both happen?
> > 
> > 
> > A separate commit applying `nixfmt` (and only that) before the commit with the functional change would make it easy to review the functional change separately.
> 
> Do you mean after? The problem is that introducing `let ... in` would indent everything by two spaces.

No, before. It's easy to ignore space changes when reviewing. Also, that way every commit is valid, which is helpful for anyone bisecting the code in the future.
