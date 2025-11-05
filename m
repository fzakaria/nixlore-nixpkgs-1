From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Nov 2025 17:05:52 +0000
Message-ID: <387072.c3492371606@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3492371606
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I don't really care too much about (non-functional) style, but there are several committers who do. I really think the culture of Nixpkg's reviews should change to heavily encourage committers to use the access they have with "Allow edits and access to secrets by maintainers" to reduce review cycles of things that are either:

1. Non-controversial Nixpkgs norms (finalAttrs, mainProgram, other things that are easy to forget or newish)
2. Non-functional (ordering of attributes, periods, caps)

And either explain what you did ("great work, I just cleaned-up things so it's easy to override") or link to a document that does (I don't think this exists). 


This is what I do at work and it works well I think.
