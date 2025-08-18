From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:17:33 +0000
Message-ID: <425040.c3196439395@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196439395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can be quite clear in the template it's just for tracking purposes [...] It's a bit more user friendly [...]

I think the whole paragraph is probably best redirected as feedback to #434609.

> As an aside, why is a package request now banned but module creation and documentation requests ok? What differentiates those from packages that don't lead to an expectation of work?

I think we should certainly talk about module creation after we're done with package requests. But I guess the problem there is not as big, I have not heard of people checklist-creating modules, which then become unmaintained. But I might be wrong.

For documentation, I don't see a problem at all. If somebody is motivated to work on documentation because they want to resolve an issue, that's **great**.

> Personally I'd even group update requests into this list too. As an active contributor I know when my packages have been updated upstream, and it's just noise to have someone create an issue a couple hours after a new release has been posted. If anything, I'd think package updates are the easiest way to learn to become a contributor and this is a perfect place to guide people from. There's definitely a lot less work for many packages during updates than writing them from scratch.

Yeah, I tend to agree here. I think package update issues could be steered into a direction of "package update *script* requests". Aka, if you find a package that is out of date, investigate whether there is a (working) update-script or not, and possibly contribute that way. But tracking (missing) package updates on their own, I don't see the value in either.
