From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:03:52 +0000
Message-ID: <425040.c3196366898@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196366898
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not exactly sure what you're saying here [@adamcstephens](https://github.com/adamcstephens) - should we auto-close these or are they "acceptable", and what does it mean if they're both? What are those expectations? :)

The expectations are what we set. We can be quite clear in the template it's just for tracking purposes and will be auto closed to set the clear expectation that it's Not Planned. This would provide an avenue who have the expectation they should be able to file a package request, while also communicating that we won't act on them. It's a bit more user friendly, without costing us anything except a template/action (which we're already considering anyway!). I've come to realize from this issue and the discussion around it that we're not going to stop people from wanting to submit package requests, so we might as well be kind about it and provide an easy outlet for those requests.

Maybe with a message with this sentiment, along with a couple simple fields, e.g. description and URL.

"Thanks for your package suggestion and interest in growing Nixpkgs! Unfortunately, as a volunteer project, Nixpkgs cannot commit to being able to fulfill this request. We highly encourage you to consider submitting a Pull Request if this is an important package for you. You can find more information <here>. Because we are unable to guarantee someone will fulfill these requests, we are going to automatically close this issue."

-----

As an aside, why is a package request now banned but module creation and documentation requests ok? What differentiates those from packages that don't lead to an expectation of work?

Personally I'd even group update requests into this list too. As an active contributor I know when my packages have been updated upstream, and it's just noise to have someone create an issue a couple hours after a new release has been posted. If anything, I'd think package updates are the easiest way to learn to become a contributor and this is a perfect place to guide people from. There's definitely a lot less work for many packages during updates than writing them from scratch.
