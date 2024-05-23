From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Thu, 23 May 2024 11:47:38 +0000
Message-ID: <308059.c2126911728@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#issuecomment-2126911728
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @SuperSandro2000 The idea was to have both version of the builder working, and slowly deprecating the old one in favor of the new one. Do you have a better idea than what I did there?
> > 
> > 
> > I fear that we get into the same unfortunate situation as we are with fetchpatch/fetchpatch2. Maybe we can migrate them all very quickly?
> 
> How about throwing a warning when `buildComposerProject` (v1) is used ? Would this be acceptable in the transition period?

There are not many php packages. We can change them all within a day. There is a new package maybe every couple of months that doesn't come from us. I'm 99.9999% sure that we would catch it if someone accidentally still used v1.

I understand the worries, but I don't see it happening. Converting to v2 can be done in different PR's imho.
