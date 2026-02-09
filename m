From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Mon, 09 Feb 2026 11:55:03 +0000
Message-ID: <380842.c3871280010@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#issuecomment-3871280010
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is MacOS with it's libffi building error the only thing that is holding this PR from being merged? Why not just exclude the interpreter from MacOS systems and merge this and wait for [libffi/libffi#571](https://github.com/libffi/libffi/issues/571) to be solved? Because it doesn't look like it's going to be fixed any time soon (Last comment is from 2022) and this PR will go into a black hole while waiting.
> 
> I ask because I had to build crystal myself with a nixpkgs overlay so I could use the interpreter.

I don't know why, but aarch64-darwin build fails even when I disable interpreter by default. hmm.. can you find the issue and fix it? I'm no longer using Nix.
