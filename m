From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 13:11:04 +0000
Message-ID: <425040.c3196783877@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196783877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we just reject such users for wanting to report back what's missing in NixOS?

It is not about "rejecting" users. It is about creating false expectations: If you're able to create a package request issue, you have a certain expectation that this might be solved by somebody else *for you*. But that expectation is bad, because it just won't happen - that's the reality of this project. A package needs someone who is invested into actually using and maintaining it. By communicating this fact clearly, we *help* these users.

> while github's cross-linking functionality had already been mentioned, a feature i found useful about open github issues is their ability to subscribe to notifications, including to notify only on close.

I see this point. In theory, it should work nicely as "please notify once somebody packages this". In practice it doesn't, because many packages are added without closing the respective issue.

Also once there is a PR, you can subscribe to it the same way - with the difference that the chance for proper notification is much higher!
