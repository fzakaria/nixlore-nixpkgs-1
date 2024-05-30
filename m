From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 13:27:25 +0000
Message-ID: <315616.c2139557125@nixpkgs.nixlore.dev>
In-Reply-To: <315616@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#issuecomment-2139557125
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Perhaps though, we can only remove the documentation?
> > 
> > I think this test still has value, so I don't think we should remove it or the documentation.
> 
> OK, another option is to slightly modify the introduction to it, such that it will mention `installCheckPhase`, and how that is preferred for most cases?

I don't think I agree `installCheckPhase` should replace `testVersion`, having both makes sense to me. I appreciate you might feel differently - perhaps let's just keep that part as it is for now?
