From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] google-cloud-sdk: 2nd fix for pyopenssl
Date: Thu, 05 Jun 2025 14:14:23 +0000
Message-ID: <413872.c2944638081@nixpkgs.nixlore.dev>
In-Reply-To: <413872@nixpkgs.nixlore.dev>
References: <413872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413872#issuecomment-2944638081
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you suggest now? i dont have permission to squash the commits in this particular PR and the history is now polluted on master. Is it sufficient that we learned our lesson or do you have something concrete in mind to do?

I don't think we have a policy for this situation so it might be worth opening an issue to discuss this.
I think the best thing to do is to change the second commit message.
Squashing the commits won't work here because then the "cherry-picked from" information would be lost.
