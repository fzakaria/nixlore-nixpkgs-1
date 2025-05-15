From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathemagix: 11126 -> 11229
Date: Thu, 15 May 2025 06:56:08 +0000
Message-ID: <406989.c2882766521@nixpkgs.nixlore.dev>
In-Reply-To: <406989@nixpkgs.nixlore.dev>
References: <406989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406989#issuecomment-2882766521
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this PR not fix issue on ZHF because i can build on my side both version. Is probably other point.
> 
> OK then please remove the ZHF in your first post.
> 
> > Also you cannot build in parallel with this app.
> 
> What do you mean ?!?! Can you be a bit more specific?

Yes, I removed the reference to ZHF. 

I was saying that this application does not seem to support compilation with all cores.
When I looked at the ZHF part, I initially thought that the compilation was taking too long and that it had timed out.
It does take a long time to compile, but I didn't get any errors.
