From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 02 Feb 2026 20:37:35 +0000
Message-ID: <342570.c3837367618@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3837367618
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Notarin](https://github.com/Notarin) IANAL but I'm pretty sure that locally patching a binary:
> 
>     * can only be illegal when bypassing a license check, encryption, or digital rights management, nothing else.
> 
>     * can be a breach of contract when explicitly forbidden by a EULA coming with the binary. This can usually lead to things like licence or account termination.
> 
>     * for the purpose of interoperability is actually protected by law in most jurisdictions (US and EU)
> 
> 
> And more importantly, the idea is not to modify and redistribute duckstation ourselves, but to publish a recipe that does it on the end user's computer automatically.
> 
> EDIT: See section (f) of https://www.law.cornell.edu/uscode/text/17/1201

That is correct. I meant patching serverside. I originally missed the "unfree" bit. But yeah, this is mostly what I was saying [here](https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3829585726).
Publishing "instructions" is very strictly not distribution of the software, and policing such a thing is not possible, or even remotely reasonable, and if it was, it would be incredibly dystopic.

But, I do remain on the stance there is no point in supporting software that will cease upstream support any second. It may even happen *today*.
I just don't see a point in updating this in nixpkgs when there are alternatives and upstream is cutting us off any second now. imo another repo is a far better place for that.
Also it is usually a good idea to respect an upstream maintainers wishes, even if they are an arse about it, and they prefer the source of their software to be their web portal.
