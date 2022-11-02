From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package structure
Date: Wed, 02 Nov 2022 01:54:29 +0000
Message-ID: <295042.c1988794697@nixpkgs.nixlore.dev>
In-Reply-To: <295042@nixpkgs.nixlore.dev>
References: <295042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295042#issuecomment-1988794697
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @blaggacao, and thank you for sharing your experience.

Currently we're in the process of narrowing down what to work on in the architecture team, and [auto-called packages](https://github.com/nixpkgs-architecture/auto-called-packages/pull/8) seems to be the obvious candidate. This is a lot narrower in scope, but we should be mindful of fitting it in the larger context that includes this thread.

As such, I don't think we need to come up with a conceptual framework for what goes into the package directories, how that's layered, etc. This allows us to keep the initial plan simple, so that we don't have to burden the community with unnecessary terminology when propose the first changes.

So for now I won't go into too much detail about the layers or other specifics, but instead rely exclusively on familiar "Nixpkgs" concepts. Your input is definitely worth circling around to when we continue this discussion.

> At risk of being ill-recived by some

It's relevant input. If someone disagrees with the article, we can have a discussion and learn together.

> All my experience so far tells me that domain centric tooling is superior for a problem domain than tooling-induced vertical slicing of that domain.

I'll note that as validation of the idea that the new directory structure should invite other files than just an callPackage-invoked package function. Thanks!
