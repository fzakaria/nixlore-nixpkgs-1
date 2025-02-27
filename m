From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump korthout/backport-action from 3.1.0 to 3.2.0
Date: Thu, 27 Feb 2025 18:41:02 +0000
Message-ID: <384747.c2688803617@nixpkgs.nixlore.dev>
In-Reply-To: <384747@nixpkgs.nixlore.dev>
References: <384747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384747#issuecomment-2688803617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [add_author_as_assignee](https://github.com/korthout/backport-action?tab=readme-ov-file#add_author_as_assignee) allows you to control whether the action should set the author of the original pull request as an assignee on the backport pull request.
> 
> New feature, which we might want to add for us.

I thought about that... the best thing would be, if we could make whoever added the backport label responsible for the backport PR and not the author. They might not even wanted to backport at all.
