From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nyan
Date: Fri, 04 Apr 2025 17:25:34 +0000
Message-ID: <389710.c2779344350@nixpkgs.nixlore.dev>
In-Reply-To: <389710@nixpkgs.nixlore.dev>
References: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710#issuecomment-2779344350
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use Mac so I might not be the right person to ask here... I do find it suspicious that `CDHash` is different: doesn't that indicate that "the thing that is being signed" is different, and not just the signature?
> 
Hmm... thanks for the insight! That makes a lot of sense - so there's an underlying reproducibility issue in the content being signed itself.

> Perhaps (but this is a long shot) the difference that the codesign tool sees but that is not visible in the end result is something that gets removed in a later phase (maybe the fixup phase?), in which case the solution might be to perform the signing step in a later phase?

Yeah this can work, I'll pause on this for now to tackle other (non apple silicon) issues. I'll be back 😤.
