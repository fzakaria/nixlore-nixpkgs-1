From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotools conflicts with sox
Date: Tue, 19 Dec 2023 19:32:01 +0000
Message-ID: <275392.c1863360129@nixpkgs.nixlore.dev>
In-Reply-To: <275392@nixpkgs.nixlore.dev>
References: <275392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275392#issuecomment-1863360129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But a "play" command in the env, to me at least, feels more audio-like than a go playground.

This is something upstream should probably fix.



> One alternative might be -- like we do for gopls, we separate the play package out into -- say -- goplay. But I don't totally like that either.

I don't really want to split the package into multiple things or to consider what to build. 😓 

> Perhaps we could close this, and I'll resolve the collision in my home manager settings:

Yeah, this is probably the best unless the binary collision is really common.
