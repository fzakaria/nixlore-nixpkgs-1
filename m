From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Mon, 18 Mar 2024 17:40:52 +0000
Message-ID: <284568.c2004551835@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#issuecomment-2004551835
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thanks for your feedback, and sorry for reaching back late.

> When these two things are done - I'm happy to assist if needed - I'm happy to help finding and fixing regressions, this is a very nice change that I'd really love to see in 24.05.

I won't/didn't find much time for working on nixpkgs this month as I'm moving. Also, the breakage that his PR causes is quite huge. I thought I could handle this with some support, but I didn't even to get my previous PRs on the builder merged that had far less impact, so I'm not that optimistic anymore. I don't think there is much chance to get it into 24.05, and I'm not even sure I'll continue work on this at all.

> I think it might be preferable to put this into a setup hook and add this via nativeBuildINputs automatically. The hook can then define its own phase. Rust and Python subsystems are essentially doing that these days. This also has the benefit that Go builds become a little more composable: when having a derivation with multiple build steps, simply add the Go hook for the relevant parts[1].

I had similar thoughts while working on this PR. I'd love to work on a design for a build hook or buildGoModule2, but I'd likely draft that out of tree. If you'd like to collaborate on that let me know.
