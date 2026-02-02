From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 02 Feb 2026 20:14:34 +0000
Message-ID: <342570.c3837308412@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3837308412
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Notarin 
IANAL but I'm pretty sure that  locally patching a binary:
- can only be illegal when bypassing a license check, encryption, or digital rights management, nothing else.
- can be a breach of contract when explicitly forbidden by a EULA coming with the binary. This can usually lead to things like licence or account termination.
- for the purpose of interoperability is actually protected by law in most jurisdictions (US and EU) 

And more importantly, the idea is not to modify and redistribute duckstation ourselves, but to publish a recipe that does it on the end user's computer automatically.

EDIT:
See section (f) of https://www.law.cornell.edu/uscode/text/17/1201
