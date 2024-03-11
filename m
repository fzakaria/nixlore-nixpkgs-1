From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Mon, 11 Mar 2024 20:34:36 +0000
Message-ID: <295040.c1989394332@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1989394332
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to switch the language, we have to make the language switchable first; an instant migration is impossible.

If we make the language switchable, we will have to support at least two languages, probably indefinitely.

If we support two or more languages, solutions from one can not be trivially reused in the other, and we double the community's support load in this area.

Meanwhile, you can already use any language as a builder
- either by setting the derivation `builder`, avoiding bash and `setup.sh` entirely,
- or by invoking the desired language in one or more of the phases

Neither of these solutions seems particularly problematic to me, so I do not believe this issue should be acted upon. We can instead address issues as they are raised by people who actually do this.
I'd be ok with closing this.
