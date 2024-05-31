From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 31 May 2024 17:03:28 +0000
Message-ID: <294504.c2142656330@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2142656330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Regarding the Darwin build failures: have you tried building your changes with #307880 as base?
> > 
> > I have not, because I don't have access to a darwin machine. So I'd need help from someone who has.
> 
> Two weeks late, I know, but if you tag me I'll test builds on Darwin, and we can chat if you need more than that.

I have rebased this branch on top of #307880 in https://github.com/wolfgangwalther/nixpkgs/tree/ld64-postgresql-outputs. I am currently building this in a VM on my linux machine - but that is rather slow. And it needs to rebuild the world, too. I had tried the same with an older version of #307880 - and that still failed the build because of LTO.

I have also applied for access to the darwin/community-builder in the meantime, so might help eventually.

In any case: Any help with the darwin `-flto` build still very much appreciated - didn't get it work, yet.
