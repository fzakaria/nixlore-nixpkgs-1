From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nim-2-0
Date: Sun, 27 Oct 2024 14:49:24 +0000
Message-ID: <350913.c2440053337@nixpkgs.nixlore.dev>
In-Reply-To: <350913@nixpkgs.nixlore.dev>
References: <350913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350913#issuecomment-2440053337
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But also can you provide like a btop or something that shows that nim 2.2.* is the problem.
> 
> 
> 
> The thing is, this CPU usage problem became _much_ more frequent after 2.2.x, so it might be the result of an undocumented change in an internal Nim component (my educated guess would be the GC).
> 
> 
> 
> It's best that we push out a Nim 2.0 package before 24.11 enters feature freeze.

I mean yes but a simple fix can be making an issue downing on the problem to ninlang or ninjas because it's not a nix problem but how nimlang or nim works.
