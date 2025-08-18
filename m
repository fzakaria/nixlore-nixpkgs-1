From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:24:09 +0000
Message-ID: <425040.c3196484249@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196484249
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, a bit late to the party but I just wanted to give my 2 cents. 

I dont think that the problem is with the package request template itself but a miscommunication between maintainers and end users about the capacity of the former to maintain a package. I think this could be solved by simply keeping the package request template but adding a disclaimer in it that for a package to be implemented it would require a dedicated maintainer. Something like:


> Thank you for contributing to Nixpkgs. Due to the large number of software hosted by Nixpkgs and our limited number of maintainers, we would need a dedicated maintainer to support this package. This includes providing updates, security fixes and responding to issues that may arise with this package. 

> If you are very interested in this package, or know someone who is, you or they may apply to be a maintainer for the package. 

> For the time being, however, if no maintainers can be found for this package, this request will be closed after 30 days. Feel free to reopen if you or someone you know would like to maintain it. 


And then the issue closes after 30 days with a CLOSED:NO-MAINTAINER tag. 

The benefit of this is that it clearly communicates that the package was requested and also that there arent any maintainers to support it at the time. And it being closed, doesn't pollute the issue list. 

Additionally, if a maintainer does come on board, then the issue would continue to function as a hub for tracking the implementation and preventing multiple PRs from being created

**TLDR:** Keep the template, add a disclaimer and close the issue after 30 days. It could also work for documentation requests and module requests.
