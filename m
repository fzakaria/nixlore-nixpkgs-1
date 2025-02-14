From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 17:30:12 +0000
Message-ID: <381862.c2659896996@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2659896996
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I only skimmed through the comments, sorry if I am repeating something that was already voiced._

EDIT(2025-02-15): I should have first said "thank you for compiling the overview and managing this conversation". I may disagree with the proposal, but it's good we're discussing this

I don't mean to discourage, but my impression is that the main motivation here is to enforce boundaries: ensure that `lib` is independent of the rest of Nixpkgs. The separate git repo approach feels like hammering a nail with a sledgehammer, we just need some other tools for determining and ensuring the direction of "arrows". The size argument is countered by git supporting sparse check-outs, and that's in spit of git being a really bad tool for the job. Labels and ACL also sound like a GitHub problem?

EDIT(2025-02-15): A later comment of @kampka also mentions flakes, which I hadn't addressed but [other people have](https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658665915), downloading the full checkout of Nixpkgs. A predictable knee-jerk reaction is that the solution is neither a fork nor a split-off, but adding a sparse checkout support to flakes
