From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 15:35:20 +0000
Message-ID: <395559.c2776206486@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776206486
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * `jjui --version` shows `(devel)` instead of the version number. This was already the case in master, but it probably should be fixed. (No idea if this can be easily fixed though, it seems like the problem might be coming from `buildGoModule`?)
> 
> Interesting point. I have the same issue with nom, where upstream _doesn't_ have it. No idea how to fix that either.

I am aware of this issue as well. It is on my TODO list. It needs seeting [go ldflags](https://nixos.org/manual/nixpkgs/stable/#var-go-ldflags), as per https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776277435. However, it does not seem to work. Or at least I do not know how to reference the built binary for the builder. I have not researched the issue yet, though. You are welcome to have a look.
