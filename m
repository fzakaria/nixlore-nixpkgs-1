From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: fix build on darwin, add mainProgram
Date: Sun, 12 May 2024 13:07:29 +0000
Message-ID: <310923.c2106241480@nixpkgs.nixlore.dev>
In-Reply-To: <310923@nixpkgs.nixlore.dev>
References: <310923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310923#issuecomment-2106241480
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the diff below fixes the clang build. (tested on x64 darwin). can probably also test using `pkgsLLVM.pidgin` on linux, but that needs to build a bunch of stuff so i didn't try.
> 
> ignore clang error.diff

I applied that change. Can you run nixpkgs-review on this PR?
