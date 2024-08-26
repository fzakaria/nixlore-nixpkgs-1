From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Silent retirement of maintainers
Date: Mon, 26 Aug 2024 21:49:53 +0000
Message-ID: <290642.c2311161309@nixpkgs.nixlore.dev>
In-Reply-To: <290642@nixpkgs.nixlore.dev>
References: <290642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290642#issuecomment-2311161309
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still interested in an RFC that also removes inactive maintainers

Why not just give them an `active = false;` flag? Or better yet a `lastActive = "2020-02-02";`? This would help with the same goal of deciding maintenance status, while retaining multiple advantages over outright deleting them:

- It doesn't look like we're erasing their contribution mark, while keeping the fruits of their labor
- It gives them a carrot (do this to get your active status back) instead of a stick (you're gone now)
- They might still be responding to specific questions, but not really doing code reviews or giving tutorials

Also: as part of any follow-up initiative, I'd like to see a very clear definition of what constitutes "activity", as well as the time frame that we're expecting people to engage within, in order to retain their active status.
