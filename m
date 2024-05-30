From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gitea: 1.21.11 -> 1.22.0
Date: Thu, 30 May 2024 09:26:47 +0000
Message-ID: <315512.c2139143602@nixpkgs.nixlore.dev>
In-Reply-To: <315512@nixpkgs.nixlore.dev>
References: <315512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315512#issuecomment-2139143602
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First and foremost, closing since this is breaking and past dead-line and not an LTS.

----

@techknowlogick thanks a lot for taking time to answer!

> I'm unsure how to introduce one without it negatively affecting the project as a whole. I'd be appreciative of anyone's suggestions on how to have one without requiring additional effort on the maintainers, 

*distro maintainer hat on*
I think it might make sense to very strictly set the scope, e.g. security-relevant patches _only_, so basically what we've been donig for gitea on 23.11 and maybe critical bugfixes, though with a clear definition of what fits in.

I'm wondering how many reviewers you'd actually need then btw: if a patch applies cleanly for instance, I don't think you'll necessarily need the same amount of code-review as it's the case for new, unreviewed patches.

But we're getting OT here and I'm not involved in gitea development, so I don't know if that even makes sense in your context.
