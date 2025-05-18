From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Sun, 18 May 2025 19:56:12 +0000
Message-ID: <400934.c2889179583@nixpkgs.nixlore.dev>
In-Reply-To: <400934@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#issuecomment-2889179583
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am new to nixpkgs, but I do think I have something to say that has not been said here (I read everything I think

How about _explicitly_ giving (more) examples (like is done in this thread)? I.e.:

```markdown
When you, for example, are intending to submit a PR to a certain package that:
- Bumps the version
- Fixes something with the Darwin build
- Fixes something with the Linux build
- Refactors something
- Adds you as a maintainer

Each of these points should count as separate changes, so _you should create_ **five** _commits here_.
```

Or even: "As a general rule of thumb, commit as often as possible without breaking things."

I was intrigued by @emilazy's remark (https://github.com/NixOS/nixpkgs/pull/339702, mentioned earlier here as well) that:
> Probably these commits didn’t have to be so thoroughly factored out, but when Jujutsu makes it this easy, why not?

Just a thought: could we include a recommendation for the `jj` tool, if it makes it easier to commit more? That would probably make things nicer and more reviewable overall. I have never seriously used `jj`, so I'm exited to see what niceties are in store for me. I heard good things.

And finally, TBH, I have been squashing a lot here in PR's, I thought people found it cleaner that way. My bad. I'll try to commit more often :)
