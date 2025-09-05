From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Fri, 05 Sep 2025 17:54:58 +0000
Message-ID: <413033.c3259277536@nixpkgs.nixlore.dev>
In-Reply-To: <413033@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#issuecomment-3259277536
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you like to co-maintain this package?
> 
> Most of the service is bumps, I am using a "If the test passes then ship It" approach and when it does't pass or someone reports a problem in it I add to the tests. The bump bot will tell you when tests fail so it's very trivial to maintain when the bot tells that the tests are passing.

Sure, I added myself to maintainer list and subscribed to Cockpit notifications on GitHub so I'm notified of a new release from there.

I also split the commit into two, one for the package and one for the module, so it's easier to review.
