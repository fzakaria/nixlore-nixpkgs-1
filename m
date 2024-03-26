From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: 1.8.4 -> 1.8.5
Date: Tue, 26 Mar 2024 13:53:43 +0000
Message-ID: <299165.c2020492559@nixpkgs.nixlore.dev>
In-Reply-To: <299165@nixpkgs.nixlore.dev>
References: <299165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299165#issuecomment-2020492559
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One test is failing on x86_64-linux
> 
> Which tests are those ? Do you get this when building `nbqa` ?

https://logs.ofborg.org/?key=nixos/nixpkgs.299165&attempt_id=c8b3ae76-35a4-479c-8519-88a13c3b4eb3

for some reason many of the prereqs are not cached and thus need to be built.  i started to build on my machine and can verify that many packages needed to get built before nbqa. had to kill the build because need my cycles for other things.
