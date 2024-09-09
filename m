From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: added thrift language server 0.2.1
Date: Mon, 09 Sep 2024 15:13:06 +0000
Message-ID: <340773.c2338395625@nixpkgs.nixlore.dev>
In-Reply-To: <340773@nixpkgs.nixlore.dev>
References: <340773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340773#issuecomment-2338395625
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is actually great, because [a very similar PR](https://github.com/NixOS/nixpkgs/pull/340767) was opened minutes before you did, which means that you could both maintain it, and have a reviewer.
> 
> The only notable change is `doCheck = false;` in the other PR. I don't have much of an opinion about reusing `pname`, or SRI hashes.
> 
> Haven't seen this happen before, but just to make things easy for the both of you, I propose to close this PR and add `ThanePatrol` as the first maintainer in the list (in the other PR). I hope that makes it a fair outcome, but we could switch it around (switch the order of maintainers and close the other PR).
> 
> > keen to be a maintainer
> 
> Does that sound alright to you @ThanePatrol and @callumio?
> 
> I don't know either of you, so fill me in if there's anything I need to know.

That seems fair to me - I'd be happy to share maintainer-ship with @ThanePatrol and add them as first maintainer in my PR - though they don't seem to be in the maintainers file or have a commit in this PR with maintainer details (please do point me in the correct direction if I'm mistaken).
