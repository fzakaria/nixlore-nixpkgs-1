From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Wed, 14 Aug 2024 13:43:54 +0000
Message-ID: <331355.c2288799820@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2288799820
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've posted reasonable responses to all the comments and there have been no responses, so I'm happy to merge this when you think it's ready.
> 
> > Should I adapt this PR to use finalAttrs-style arguments?
> 
> Your call. I don't mind if it's done separately. `omnisharp-roslyn` also needs a fix.

I've applied the changes from https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1705509681, but otherwise I think the feedback is either personal preferences, or best addressed while fixing the recursive definitions to use `finalAttrs`.

I think that's best done in a fresh PR, so if you're happy, I'm happy. Let's get this merged!
