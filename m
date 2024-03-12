From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Tue, 12 Mar 2024 08:48:16 +0000
Message-ID: <295040.c1991061084@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1991061084
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

> If we want to switch the language, we have to make the language switchable first; an instant migration is impossible.

As @DavHau wrote, that seems useful in itself

> If we support two or more languages, solutions from one can not be trivially reused in the other, and we double the community's support load in this area.

What about the language-agnostic interface you and @DavHau suggested?

> Meanwhile, you can already use any language as a builder
> 
>     * either by setting the derivation `builder`, avoiding bash and `setup.sh` entirely,
> 
>     * or by invoking the desired language in one or more of the phases
> 
> 
> Neither of these solutions seems particularly problematic to me, so I do not believe this issue should be acted upon. We can instead address issues as they are raised by people who actually do this.

Precisely because it isn't the default (the point of this issue) or even a documented option, nobody will _actually_ do this in nixpkgs. I think it would be seen as unnecessary except for the absolute biggest scripts. Meanwhile, small packages continue to suffer from bash pitfalls.
