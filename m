From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "workflows/eval: Add the eval summary as a comment"
Date: Tue, 03 Dec 2024 09:19:56 +0000
Message-ID: <361388.c2513965575@nixpkgs.nixlore.dev>
In-Reply-To: <361388@nixpkgs.nixlore.dev>
References: <361388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361388#issuecomment-2513965575
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I will now always get a notification even if no human has responded to my PR.
> > >
> > >
> > > Yeah. Annoying.
> > > Is there any way to have the bot post the eval results into the PR description / body, maybe replacing a special placeholder in the template?
> >
> >
> > Don't think github actions have currently permissions to do that.
>
> `gh pr edit <NUMBER> --body "BODY"` should work?

Ok. Maybe you can try this in a follow up pull request.
